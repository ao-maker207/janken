janken_keywords = "じゃんけん..."
pon_keyword = "ホイ！"

loop do
  puts janken_keywords
  puts "0(グー) / 1(チョキ) / 2(パー) / 3(戦わない)"

  player_hand = gets.to_i
  enemy_hand = rand(3)

  if player_hand == 3
    puts "----------------------------"
    puts "あなた：戦わないを選択しました"
    break
  elsif player_hand < 0 || player_hand > 3
    puts "不正な値です。0～3の数字を入力してください。"
    next
  end

  puts pon_keyword
  puts "----------------------------"

  if player_hand == 0
    puts "あなた：グーを出しました"
  elsif player_hand == 1
    puts "あなた：チョキを出しました"
  elsif player_hand == 2
    puts "あなた：パーを出しました"
  end

  if enemy_hand == 0
    puts "相手：グーを出しました"
  elsif enemy_hand == 1
    puts "相手：チョキを出しました"
  elsif enemy_hand == 2
    puts "相手：パーを出しました"
  end
  puts "----------------------------"

  janken_result = ""

  if player_hand == enemy_hand
    janken_keywords = "あいこで..."
    pon_keyword = "ショ！"
    next
  elsif (player_hand == 0 && enemy_hand == 1) || (player_hand == 1 && enemy_hand == 2) || (player_hand == 2 && enemy_hand == 0)
    janken_result = "win"
    puts "あっち向いて～"
  else
    janken_result = "lose"
    puts "あっち向いて～"
  end

  puts "0(上) / 1(下) / 2(左) / 3(右)"
  player_direction = gets.to_i
  enemy_direction = rand(4)

  if player_direction == 0
    puts "ホイ！\n----------------------------\nあなた：上"
  elsif player_direction == 1
    puts "ホイ！\n----------------------------\nあなた：下"
  elsif player_direction == 2
    puts "ホイ！\n----------------------------\nあなた：左"
  elsif player_direction == 3
    puts "ホイ！\n----------------------------\nあなた：右"
  else
    puts "不正な値です。0～3の数字を入力してください。じゃんけんからやり直します。"
    janken_keywords = "じゃんけん..."
    pon_keyword = "ホイ！"
    next
  end

  if enemy_direction == 0
    puts "相手：上"
  elsif enemy_direction == 1
    puts "相手：下"
  elsif enemy_direction == 2
    puts "相手：左"
  elsif enemy_direction == 3
    puts "相手：右"
  end
  puts "----------------------------"

  if player_direction == enemy_direction
    if janken_result == "win"
      puts "あなたの勝ちです！おめでとう！"
    else
      puts "あなたの負けです...残念！"
    end
    break
  else
    puts "もう一度じゃんけんから！"
    puts "----------------------------"
    janken_keywords = "じゃんけん..."
    pon_keyword = "ホイ！"
  end
end