# ============================================================
# Katkı Controller
# ============================================================
class ContributionsController < ApplicationController
  before_action :require_login

  def create
    data = JSON.parse(request.body.read) rescue params.to_unsafe_h

    contribution = current_user.contributions.build(
      place_id: data["place_id"],
      contribution_type: data["contribution_type"],
      status: :pending,
      data: data.except("place_id", "contribution_type")
    )

    if contribution.save
      render json: { success: true }
    else
      render json: { success: false, errors: contribution.errors.full_messages }, status: :unprocessable_entity
    end
  end
end
