# ============================================================
# Admin Katkı Moderasyonu
# ============================================================
module Admin
  class ContributionsController < BaseController
    def index
      @contributions = Contribution.where.not(contribution_type: "saved").includes(:user, :place).order(created_at: :desc)
      @contributions = @contributions.where(status: params[:status].to_i) if params[:status].present?
    end

    def approve
      contribution = Contribution.find(params[:id])
      contribution.update!(status: :approved, reviewer: current_user, reviewed_at: Time.current)
      redirect_to admin_contributions_path, notice: "Katkı onaylandı."
    end

    def reject
      contribution = Contribution.find(params[:id])
      contribution.update!(status: :rejected, reviewer: current_user, reviewed_at: Time.current, reject_reason: params[:reason])
      redirect_to admin_contributions_path, notice: "Katkı reddedildi."
    end
  end
end
