print "Digite a conta: "
conta = gets.to_s.strip.tr(",", ".").match(/\A(-?\d+(?:\.\d+)?)\s*([+\-*\/])\s*(-?\d+(?:\.\d+)?)\z/)
abort "inválida." unless conta

a, operador, b = conta[1].to_f, conta[2], conta[3].to_f
abort "Não é possível dividir por zero." if operador == "/" && b.zero?

resultado = a.send(operador, b)
puts "= #{resultado % 1 == 0 ? resultado.to_i : resultado.round(10).to_s.tr('.', ',')}"
