puts "Calculadora"

def ler_numero(mensagem)
  loop do
    print mensagem
    entrada = gets.chomp.gsub(",", ".")
    
    begin
      return Float(entrada)
    rescue ArgumentError
      puts "Entrada inválida! Digite apenas números."
    end
  end
end

num1 = ler_numero("Digite o primeiro número: ")
num2 = ler_numero("Digite o segundo número: ")

puts "Escolha a operação:"
puts "1 - Adição"
puts "2 - Subtração"
puts "3 - Multiplicação"
puts "4 - Divisão"

operacao = nil
loop do
  print "Digite o número da operação desejada: "
  entrada_op = gets.chomp
  
  if ["1", "2", "3", "4"].include?(entrada_op)
    operacao = entrada_op.to_i
    break
  else
    puts "Opção inválida! Escolha 1, 2, 3 ou 4."
  end
end

case operacao
when 1
  resultado = num1 + num2
when 2
  resultado = num1 - num2
when 3
  resultado = num1 * num2
when 4
  if num2 == 0
    resultado = "Erro! Não é possível dividir por zero."
  else
    resultado = num1 / num2
  end
end

if resultado.is_a?(Float) && resultado % 1 == 0
  resultado = resultado.to_i
end

puts "O resultado é: #{resultado}"
