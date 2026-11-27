package vn.demo.service;

import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import vn.demo.entity.User;

public interface UserService {

    void register(User user);
    User login(String username, String password);

    Page<User> search(String keyword, Pageable pageable);
    Optional<User> findById(Long id);
    User create(User user);
    User update(User form);
    void delete(Long id);
}