class UploadsController < ApplicationController
  def index
    # This action can be used to list uploaded files if needed
    render json: { message: 'Upload endpoint is ready' }, status: :ok
  end

  def create
    access_token = request.headers[:Authorization]

    uploaded_file = params[:content]

    unless uploaded_file.present?
      return render json: { error: 'No file uploaded' }, status: :bad_request
    end

    filename = uploaded_file.original_filename
    content_type = uploaded_file.content_type

    save_path = Rails.root.join('uploads', filename)
    File.open(save_path, 'wb') do |file|
      file.write(uploaded_file.read)
    end

    render json: {
      message: "File '#{filename}' received",
      content_type: content_type
    }, status: :ok
  rescue => e
    render json: { error: e.message }, status: :internal_server_error
  end

  def receive_webhook
    headers = request.headers
    # Handle incoming webhook requests here
    render json: { message: 'Webhook received' }, status: :ok
  end

  def update_status
    headers = request.headers
    params = request.params
    # Handle status update requests here
    render json: { message: 'Status update received' }, status: :ok
  end
end
