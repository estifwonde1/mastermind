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
        @breaker = breaker
        @maker = maker
        @secret_code = []
        @guess = []
    end

    def random(shuffle)
        @color = ['white','grey','yellow','blue','red','green']  
        @secret_code = color.sample(4)
       
    end
    def player_1(breaker)
        correct = 0
        positon = 0
        @secret_code.each_with_index do |color, i|
            if @guess[i]==color
                correct += 1
                
            elsif @guess.include?(color)
                positon += 1
                
            else
                
                puts "try again"
               
            end
            
        if correct == 4 
            puts "congratulation u cracked the code"

        end
        end
        puts positon
    end
    def player_2(maker)
        puts "make a guess"
        @guess = gets.chomp.split(' ')
        
       
        
    end    
end
h = Game.new("breaker","maker")
h.color_dots
h.table_set
h.random('color')
h.player_2("maker")
h.player_1("breaker")