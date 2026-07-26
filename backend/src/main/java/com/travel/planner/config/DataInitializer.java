package com.travel.planner.config;

import com.travel.planner.model.User;
import com.travel.planner.repository.UserRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer implements CommandLineRunner {
    
    private static final Logger logger = LoggerFactory.getLogger(DataInitializer.class);
    
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private PasswordEncoder passwordEncoder;
    
    @Override
    public void run(String... args) throws Exception {
        // 修复测试用户密码（确保BCrypt hash正确）
        if (userRepository.count() > 0) {
            logger.info("数据库已有用户数据，修复密码...");
            String encodedPassword = passwordEncoder.encode("password123");
            userRepository.findAll().forEach(user -> {
                user.setPassword(encodedPassword);
                userRepository.save(user);
            });
            logger.info("密码修复完成");
            return;
        }
        
        logger.info("开始初始化测试用户数据...");
        
        // 创建测试用户
        User user1 = new User();
        user1.setNickname("辙迹用户A");
        user1.setAvatar("https://example.com/avatar1.jpg");
        user1.setEmail("userA@test.com");
        user1.setPhone("13800000001");
        user1.setPassword(passwordEncoder.encode("password123"));
        user1.setPoints(150);
        user1.setLanguage("zh");
        user1.setIsPhotographer(false);
        user1.setPhotographerStatus("pending");
        userRepository.save(user1);
        
        User user2 = new User();
        user2.setNickname("辙迹用户B");
        user2.setAvatar("https://example.com/avatar2.jpg");
        user2.setEmail("userB@test.com");
        user2.setPhone("13800000002");
        user2.setPassword(passwordEncoder.encode("password123"));
        user2.setPoints(80);
        user2.setLanguage("zh");
        user2.setIsPhotographer(false);
        user2.setPhotographerStatus("pending");
        userRepository.save(user2);
        
        User user3 = new User();
        user3.setNickname("辙迹用户C");
        user3.setAvatar("https://example.com/avatar3.jpg");
        user3.setEmail("userC@test.com");
        user3.setPhone("13800000003");
        user3.setPassword(passwordEncoder.encode("password123"));
        user3.setPoints(320);
        user3.setLanguage("en");
        user3.setIsPhotographer(true);
        user3.setPhotographerStatus("approved");
        userRepository.save(user3);
        
        User user4 = new User();
        user4.setNickname("辙迹用户D");
        user4.setAvatar("https://example.com/avatar4.jpg");
        user4.setEmail("userD@test.com");
        user4.setPhone("13800000004");
        user4.setPassword(passwordEncoder.encode("password123"));
        user4.setPoints(45);
        user4.setLanguage("zh");
        user4.setIsPhotographer(false);
        user4.setPhotographerStatus("pending");
        userRepository.save(user4);
        
        User user5 = new User();
        user5.setNickname("辙迹用户E");
        user5.setAvatar("https://example.com/avatar5.jpg");
        user5.setEmail("userE@test.com");
        user5.setPhone("13800000005");
        user5.setPassword(passwordEncoder.encode("password123"));
        user5.setPoints(500);
        user5.setLanguage("zh");
        user5.setIsPhotographer(true);
        user5.setPhotographerStatus("approved");
        userRepository.save(user5);
        
        logger.info("测试用户数据初始化完成，共创建5个用户");
        logger.info("测试账号：userA@test.com / password123");
    }
}
