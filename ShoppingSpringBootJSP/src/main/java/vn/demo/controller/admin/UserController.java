package vn.demo.controller.admin;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;
import vn.demo.entity.User;
import vn.demo.service.UserService;

@Controller
@RequestMapping("/admin/users")
public class UserController {

    private static final String LIST_URL = "redirect:/admin/users/searchpaginated";

    @Autowired
    private UserService userService;

    @RequestMapping("/searchpaginated")
    public String search(ModelMap model,
                         @RequestParam(name = "keyword", required = false) String keyword,
                         @RequestParam("page") Optional<Integer> page,
                         @RequestParam("size") Optional<Integer> size) {

        int currentPage = Math.max(page.orElse(1), 1);
        int pageSize = Math.min(Math.max(size.orElse(5), 1), 100);

        Pageable pageable = PageRequest.of(currentPage - 1, pageSize, Sort.by("id"));
        Page<User> resultPage = userService.search(keyword, pageable);

        if (keyword != null && !keyword.isBlank()) {
            model.addAttribute("keyword", keyword.trim());
        }

        int totalPages = resultPage.getTotalPages();
        if (totalPages > 0) {
            int start = Math.max(1, currentPage - 2);
            int end = Math.min(currentPage + 2, totalPages);
            List<Integer> pageNumbers = IntStream.rangeClosed(start, end).boxed().collect(Collectors.toList());
            model.addAttribute("pageNumbers", pageNumbers);
        }
        model.addAttribute("userPage", resultPage);
        return "admin/user/list";
    }

    @GetMapping("/add")
    public String add(Model model) {
        model.addAttribute("user", new User());
        return "admin/user/form";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable("id") Long id, Model model, RedirectAttributes ra) {
        Optional<User> opt = userService.findById(id);
        if (opt.isEmpty()) {
            ra.addFlashAttribute("error", "Không tìm thấy người dùng!");
            return LIST_URL;
        }
        User u = opt.get();
        u.setPassword(null); 
        model.addAttribute("user", u);
        return "admin/user/form";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute("user") User user,
                       Model model, HttpSession session, RedirectAttributes ra) {
        boolean isNew = (user.getId() == null);
        try {
            User saved = isNew ? userService.create(user) : userService.update(user);

            User account = (User) session.getAttribute("account");
            if (!isNew && account != null && account.getId().equals(saved.getId())) {
                session.setAttribute("account", saved);
            }
            ra.addFlashAttribute("message", isNew ? "Thêm người dùng thành công!" : "Cập nhật người dùng thành công!");
            return LIST_URL;
        } catch (IllegalArgumentException e) {
            user.setPassword(null);
            model.addAttribute("alert", e.getMessage());
            return "admin/user/form";
        }
    }

    @PostMapping("/delete/{id}")
    public String delete(@PathVariable("id") Long id, HttpSession session, RedirectAttributes ra) {
        User account = (User) session.getAttribute("account");
        if (account != null && account.getId().equals(id)) {
            ra.addFlashAttribute("error", "Bạn không thể xóa chính tài khoản đang đăng nhập!");
            return LIST_URL;
        }
        try {
            if (userService.findById(id).isEmpty()) {
                ra.addFlashAttribute("error", "Không tìm thấy người dùng!");
            } else {
                userService.delete(id);
                ra.addFlashAttribute("message", "Xóa người dùng thành công!");
            }
        } catch (DataIntegrityViolationException e) {
            ra.addFlashAttribute("error", "Không thể xóa người dùng đang được sử dụng!");
        }
        return LIST_URL;
    }
}