class ApplicationController < ActionController::API
	before_action :set_cors_headers

	# Simple CORS support for development (allows requests from the Vite dev server)
	def set_cors_headers
		headers['Access-Control-Allow-Origin'] = '*'
		headers['Access-Control-Allow-Methods'] = 'GET, POST, PUT, PATCH, DELETE, OPTIONS'
		headers['Access-Control-Allow-Headers'] = 'Origin, Content-Type, Accept, Authorization'
	end

	# Handle preflight OPTIONS requests
	def cors_preflight_check
		head :ok
	end
end
