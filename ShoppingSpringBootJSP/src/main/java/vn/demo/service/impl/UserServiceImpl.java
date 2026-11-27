package vn.demo.service.impl;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import vn.demo.entity.User;
import vn.demo.repository.UserRepository;
import vn.demo.service.UserService;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserRepository userRepository;

    private final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();


    @Override
    public void register(User user) {
        validateCommon(user);
        if (isBlank(user.getPassword()) || user.getPassword().length() < 6) {
            throw new IllegalArgumentException("Mật khẩu phải có ít nhất 6 ký tự!");
        }
        if (userRepository.existsByUsername(user.getUsername())) {
            throw new IllegalArgumentException("Tên đăng nhập đã tồn tại!");
        }
        if (userRepository.existsByEmail(user.getEmail())) {
            throw new IllegalArgumentException("Email đã được sử dụng!");
        }
        user.setRoleId(1); 
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        userRepository.save(user);
    }

    @Override
    public User login(String username, String password) {
        return userRepository.findByUsername(username)
                .filter(u -> passwordEncoder.matches(password, u.getPassword()))
                .orElse(null);
    }

    // Admin

    @Override
    public Page<User> search(String keyword, Pageable pageable) {
        if (isBlank(keyword)) {
            return userRepository.findAll(pageable);
        }
        return userRepository.search(keyword.trim(), pageable);
    }

    @Override
    public Optional<User> findById(Long id) {
        return userRepository.findById(id);
    }

    @Override
    public User create(User user) {
        validateCommon(user);
        if (isBlank(user.getPassword()) || user.getPassword().length() < 6) {
            throw new IllegalArgumentException("Mật khẩu phải có ít nhất 6 ký tự!");
        }
        if (userRepository.existsByUsername(user.getUsername())) {
            throw new IllegalArgumentException("Tên đăng nhập đã tồn tại!");
        }
        if (userRepository.existsByEmail(user.getEmail())) {
            throw new IllegalArgumentException("Email đã được sử dụng!");
        }
        normalizeRole(user);
        user.setId(null);
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        return userRepository.save(user);
    }

    @Override
    public User update(User form) {
        User db = userRepository.findById(form.getId())
                .orElseThrow(() -> new IllegalArgumentException("Không tìm thấy người dùng!"));

        validateCommon(form);
        if (userRepository.existsByUsernameAndIdNot(form.getUsername(), form.getId())) {
            throw new IllegalArgumentException("Tên đăng nhập đã tồn tại!");
        }
        if (userRepository.existsByEmailAndIdNot(form.getEmail(), form.getId())) {
            throw new IllegalArgumentException("Email đã được sử dụng!");
        }
        normalizeRole(form);

        db.setUsername(form.getUsername());
        db.setFullName(form.getFullName());
        db.setEmail(form.getEmail());
        db.setRoleId(form.getRoleId());

        if (!isBlank(form.getPassword())) {
            if (form.getPassword().length() < 6) {
                throw new IllegalArgumentException("Mật khẩu phải có ít nhất 6 ký tự!");
            }
            db.setPassword(passwordEncoder.encode(form.getPassword()));
        }
        return userRepository.save(db);
    }

    @Override
    public void delete(Long id) {
        userRepository.deleteById(id);
    }


    private void validateCommon(User user) {
        if (isBlank(user.getFullName()) || isBlank(user.getUsername()) || isBlank(user.getEmail())) {
            throw new IllegalArgumentException("Vui lòng nhập đầy đủ thông tin!");
        }
        user.setFullName(user.getFullName().trim());
        user.setUsername(user.getUsername().trim());
        user.setEmail(user.getEmail().trim());
        if (!user.getEmail().contains("@")) {
            throw new IllegalArgumentException("Email không hợp lệ!");
        }
    }

    private void normalizeRole(User user) {
        if (user.getRoleId() != 1 && user.getRoleId() != 2) {
            user.setRoleId(1);
        }
    }

    private boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }
}