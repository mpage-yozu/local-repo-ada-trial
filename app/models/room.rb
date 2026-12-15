class Room
  Record = Struct.new(:slug, :name, :seats, :screen, :level, :free_at, :today, keyword_init: true) do
    def free? = free_at.nil?
    def to_param = slug
  end

  ALL = [
    Record.new(slug: "quay", name: "The Quay", seats: 8, screen: "Wall screen", level: 2, free_at: nil, today: [ { time: "10:00", by: "Asha Reid", for: "Sprint review" } ]),
    Record.new(slug: "mooring", name: "Mooring", seats: 4, screen: "Monitor", level: 2, free_at: "11:30", today: [ { time: "09:30", by: "Tomas Vega", for: "Design critique" } ]),
    Record.new(slug: "lighthouse", name: "Lighthouse", seats: 12, screen: "Wall screen", level: 3, free_at: nil, today: [ { time: "13:00", by: "Mina Okafor", for: "Quarterly planning" } ]),
    Record.new(slug: "jetty", name: "Jetty", seats: 6, screen: "Monitor", level: 3, free_at: "14:00", today: [ { time: "12:00", by: "Jo Mercer", for: "1:1" } ])
  ].freeze

  def self.all = ALL
  def self.find(slug) = ALL.find { it.slug == slug }
end
