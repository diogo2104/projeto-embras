# The frontend uses a same-origin /api proxy. Cross-origin access is opt-in.
allowed_origins = ENV.fetch("CORS_ALLOWED_ORIGINS", "").split(",").map(&:strip)
  .reject { |origin| origin.empty? || origin == "*" || origin == "null" }

unless allowed_origins.empty?
  Rails.application.config.middleware.insert_before 0, Rack::Cors do
    allow do
      origins(*allowed_origins)
      resource "*",
        headers: ["Content-Type", "Authorization"],
        methods: [:get, :post, :put, :patch, :delete, :options, :head]
    end
  end
end
