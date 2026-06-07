module RegistrationsHelper
  def country_options
    ISO3166::Country.all
      .select(&:country_code)
      .sort_by(&:common_name)
      .map do |country|
        [
          "#{country.common_name}",
          country.alpha2
        ]
      end
  end
end
