class PostsController < ApplicationController
  # Automatically loads the correct post before these actions run
  before_action :set_post, only: %i[ show edit update destroy ]

  # GET /posts — fetches all blog posts for the index page
  def index
    @posts = Post.all
  end

  # GET /posts/1 — displays a single post (post is loaded by before_action)
  def show
  end

  # GET /posts/new — prepares an empty post object for the new post form
  def new
    @post = Post.new
  end

  # GET /posts/1/edit — loads existing post into the edit form (loaded by before_action)
  def edit
  end

  # POST /posts — saves a new post to the database
  def create
    @post = Post.new(post_params)

    respond_to do |format|
      if @post.save
        # Success: redirect to the post page with a success message
        format.html { redirect_to @post, notice: "Post was successfully created." }
        format.json { render :show, status: :created, location: @post }
      else
        # Failure: re-render the form with error messages
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @post.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /posts/1 — updates an existing post
  def update
    respond_to do |format|
      if @post.update(post_params)
        format.html { redirect_to @post, notice: "Post was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @post }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @post.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /posts/1 — permanently deletes a post
  def destroy
    @post.destroy!

    respond_to do |format|
      # Redirect back to the posts list after deletion
      format.html { redirect_to posts_path, notice: "Post was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    # Finds the post by ID from the URL and stores it in @post
    def set_post
      @post = Post.find(params.expect(:id))
    end

    # Strong parameters — only allows title and body to be saved, blocking any other fields
    def post_params
      params.expect(post: [ :title, :body ])
    end
end