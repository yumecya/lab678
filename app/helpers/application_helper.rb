module ApplicationHelper
  def header_class
    return '' unless logged_in?
    
    # Проверяем текущую роль пользователя
    puts "DEBUG: Текущий пользователь: #{current_user.inspect}"
    puts "DEBUG: Роль пользователя: #{current_user.role.inspect}"
    puts "DEBUG: Тип роли: #{current_user.role.class}"
    
    case current_user.role.to_s
    when 'user'
      'header-user'
    when 'superuser'
      'header-superuser'
    when 'admin'
      'header-admin'
    else
      puts "DEBUG: Неизвестная роль: #{current_user.role}"
      ''
    end
  end
  
  def header_color
    return 'transparent' unless logged_in?
    
    case current_user.role.to_s
    when 'user'
      'white'
    when 'superuser'
      'gray'
    when 'admin'
      'black'
    else
      'transparent'
    end
  end
  
  def role_name(role)
    role.to_s.humanize
  end
end