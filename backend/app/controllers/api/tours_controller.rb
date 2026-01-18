module Api
  class ToursController < ApplicationController
    # Get pending tour steps for the user
    def index
      user = find_or_seed_user
      all_steps = get_default_steps

      # Get or create user tour
      user_tour = user.user_tours.find_or_create_by(title: 'Onboarding')
      completed = user_tour.completed_steps || []

      # Filter only pending steps
      pending_steps = filter_pending(all_steps, completed)

      render json: {
        all_steps: all_steps,
        pending_steps: pending_steps,
        completed_steps: completed,
        user_tour_id: user_tour.id
      }
    end

    # Mark a step as completed
    def complete_step
      user = find_or_seed_user
      user_tour = user.user_tours.find_or_create_by(title: 'Onboarding')

      step_id = params[:step_id]
      completed = (user_tour.completed_steps || []).uniq

      if step_id.present? && !completed.include?(step_id)
        completed << step_id
        user_tour.update(completed_steps: completed)
      end

      pending_steps = filter_pending(get_default_steps, completed)
      render json: { completed_steps: completed, pending_steps: pending_steps }
    end

    # Reset all completed steps (used by "Reiniciar tour")
    def reset
      user = find_or_seed_user
      user_tour = user.user_tours.find_or_create_by(title: 'Onboarding')
      user_tour.update(completed_steps: [])

      all_steps = get_default_steps
      render json: { completed_steps: [], pending_steps: all_steps }
    end

    private

    def find_or_seed_user
      User.first || User.create!(name: 'Demo User', email: 'demo@example.com')
    end

    def filter_pending(all_steps, completed)
      all_steps.reject { |step| completed.include?(step[:id]) }
    end

    def get_default_steps
      [
        {
          id: 'step-1',
          title: 'Bienvenida',
          text: 'Haz clic en el menú (tres barras) para ver las opciones.',
          attachTo: { element: '.menu-toggle', on: 'bottom' }
        },
        {
          id: 'step-2',
          title: 'Ir a Configuración',
          text: 'Ahora pulsa Configuración para editar tu perfil.',
          attachTo: { element: '.menu-config', on: 'right' }
        },
        {
          id: 'step-3',
          title: 'Cambia tu nombre',
          text: 'Edita tu nombre y guarda los cambios.',
          attachTo: { element: '.profile-name-input', on: 'bottom' }
        }
      ]
    end
  end
end
