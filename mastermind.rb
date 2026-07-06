require 'colorize'
require 'tty-table'
module Rules

    
end
module Setup
    def color_dots
        puts 'choose from this color'
        print '● '.green
        print '● '.red
        print '● '.blue
        print '● '.yellow
        print '● '.grey
        print '● '.white
        puts ""
    end
    def correct
        
    end
    def postion
        
    end
    def table_set
        header =['colors','correct','position']
        rows = [['colors','correct','postion'],
        ['colors','correct','postion'],
        ['colors','correct','postion'],
        ['colors','correct','postion'],
        ['colors','correct','postion'],
        ['colors','correct','postion'],
        ['colors','correct','postion'],
        ['colors','correct','postion'],
        ['colors','correct','postion']     
    ]
    table = TTY::Table.new(header,rows)
    puts table.render(:unicode)
    end
end
class Game
    attr_accessor :color, :correct ,:position,:breaker,:maker
    include Rules
    include Setup
    def initialize(breaker,maker)
        :breaker = a
        :maker = b
    end
       
              

    def random(shuffle)
        @color = ['●'.white,'●'.grey,'●'.yellow,'●'.blue,'●'.red,'●'.green] 
        random_four=color.sample(4)
        puts random_four.join(' ')
    end
    def player_1(breaker)


    end
    def player_2(maker)
        
        
    end
    
    
    
end
h = Game.new
h.color_dots
h.table_set
h.random('color')