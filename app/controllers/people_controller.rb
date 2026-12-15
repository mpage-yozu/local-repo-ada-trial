class PeopleController < ApplicationController
  def index
    @people = [
      { slug: "asha-reid", name: "Asha Reid", initials: "AR", team: "Design", days: "Mon, Tue, Thu", desk: "D4" },
      { slug: "tomas-vega", name: "Tomas Vega", initials: "TV", team: "Engineering", days: "Tue, Wed", desk: "E9" },
      { slug: "mina-okafor", name: "Mina Okafor", initials: "MO", team: "Product", days: "Mon, Wed, Thu", desk: nil },
      { slug: "jo-mercer", name: "Jo Mercer", initials: "JM", team: "Operations", days: "Every day", desk: "A1" }
    ]
  end
end
