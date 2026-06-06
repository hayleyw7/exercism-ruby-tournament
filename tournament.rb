class Tournament
  def self.tally(input)
    header = "Team                           | MP |  W |  D |  L |  P\n"

    if input == "\n"
      header
    else
      teams = Hash.new { |hash, team| hash[team] = { mp: 0, w: 0, d: 0, l: 0, p: 0 } }

      input.lines.each do |line|
        team_one, team_two, result = line.chomp.split(";")

        teams[team_one]
        teams[team_two]

        teams[team_one][:mp] += 1
        teams[team_two][:mp] += 1

        if result == "win"
          teams[team_one][:w] += 1
          teams[team_one][:p] += 3
          teams[team_two][:l] += 1
        elsif result == "loss"
          teams[team_two][:w] += 1
          teams[team_two][:p] += 3
          teams[team_one][:l] += 1
        elsif result == "draw"
          teams[team_one][:d] += 1
          teams[team_one][:p] += 1
          teams[team_two][:d] += 1
          teams[team_two][:p] += 1
        end
      end

      rows = teams.sort_by { |team, stats| [-stats[:p], team] }.map do |team, stats|
        "#{team.ljust(30)} |  #{stats[:mp]} |  #{stats[:w]} |  #{stats[:d]} |  #{stats[:l]} | #{stats[:p].to_s.rjust(2)}\n"
      end

      header + rows.join
    end
  end
end
