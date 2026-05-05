# ============================================================
# Public Profil Controller
# ============================================================
class UsersController < ApplicationController
  def show
    @user = User.find_by(username: params[:id])

    if @user.nil?
      redirect_to root_path
      return
    end

    @contributions = @user.contributions.approved.recent.limit(20)
    @submitted_places = @user.submitted_places.approved.includes(:category).limit(6)
    @saved_places = @user.saved_places.includes(place: :category).order(created_at: :desc).limit(8)
    @activities = @user.contributions.recent.limit(15)

    set_meta_tags(
      title: "#{@user.name} (@#{@user.username})",
      description: @user.bio || "#{@user.name} — İnziva topluluğu üyesi."
    )
  end
end
