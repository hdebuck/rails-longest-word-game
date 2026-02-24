require "open-uri"

class GamesController < ApplicationController
  def new
    @letters = Array.new(10) { ("A".."Z").to_a.sample }
  end
  def score
    grid = params[:grid].upcase.chars
    @word = params[:word]
    word_array = @word.upcase().chars
    is_valid_word = word_array.all? do |letter|
      word_array.count(letter) <= grid.count(letter)
    end

    @word = params[:word]
    url = "https://dictionary.lewagon.com/#{@word}"
    @api_response = JSON.parse(URI.parse(url).read)["found"]
    # Le mot ne peut pas être créé à partir de la grille d’origine.
    if is_valid_word && @api_response
      @message = "cheater !"
    # Le mot est valide d’après la grille, mais ce n’est pas un mot anglais valide.
    elsif !is_valid_word
     @message = "not english !"
    # Le mot est valide d’après la grille et est un mot anglais valide.
    else
      @message = "good job !"
    end
  end
end
