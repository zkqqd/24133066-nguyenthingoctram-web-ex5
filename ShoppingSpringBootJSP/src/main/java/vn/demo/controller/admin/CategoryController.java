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
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import vn.demo.entity.Category;
import vn.demo.service.CategoryService;

@Controller
@RequestMapping("/admin/categories")
public class CategoryController {

    private static final String LIST_URL = "redirect:/admin/categories/searchpaginated";

    @Autowired
    private CategoryService categoryService;

    @RequestMapping("/searchpaginated")
    public String search(ModelMap model,
                         @RequestParam(name = "name", required = false) String name,
                         @RequestParam("page") Optional<Integer> page,
                         @RequestParam("size") Optional<Integer> size) {

        int currentPage = Math.max(page.orElse(1), 1);
        int pageSize = Math.min(Math.max(size.orElse(5), 1), 100);

        Pageable pageable = PageRequest.of(currentPage - 1, pageSize, Sort.by("id"));
        Page<Category> resultPage;

        if (StringUtils.hasText(name)) {
            resultPage = categoryService.findByNameContaining(name.trim(), pageable);
            model.addAttribute("name", name.trim());
        } else {
            resultPage = categoryService.findAll(pageable);
        }

        int totalPages = resultPage.getTotalPages();
        if (totalPages > 0) {
            int start = Math.max(1, currentPage - 2);
            int end = Math.min(currentPage + 2, totalPages);
            List<Integer> pageNumbers = IntStream.rangeClosed(start, end).boxed().collect(Collectors.toList());
            model.addAttribute("pageNumbers", pageNumbers);
        }
        model.addAttribute("categoryPage", resultPage);
        return "admin/category/list";
    }

    @GetMapping("/add")
    public String add(Model model) {
        model.addAttribute("category", new Category());
        return "admin/category/form";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable("id") Long id, Model model, RedirectAttributes ra) {
        Optional<Category> opt = categoryService.findById(id);
        if (opt.isEmpty()) {
            ra.addFlashAttribute("error", "Không tìm thấy danh mục!");
            return LIST_URL;
        }
        model.addAttribute("category", opt.get());
        return "admin/category/form";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute("category") Category category,
                       Model model, RedirectAttributes ra) {

        if (!StringUtils.hasText(category.getName())) {
            model.addAttribute("alert", "Tên danh mục không được để trống!");
            return "admin/category/form";
        }
        category.setName(category.getName().trim());
        if (category.getImages() != null) {
            category.setImages(category.getImages().trim());
        }

        boolean isNew = (category.getId() == null);
        Category target;
        if (isNew) {
            target = new Category();
        } else {
            Optional<Category> opt = categoryService.findById(category.getId());
            if (opt.isEmpty()) {
                ra.addFlashAttribute("error", "Không tìm thấy danh mục!");
                return LIST_URL;
            }
            target = opt.get();
        }
        target.setName(category.getName());
        target.setImages(category.getImages());
        target.setStatus(category.getStatus());
        categoryService.save(target);

        ra.addFlashAttribute("message", isNew ? "Thêm danh mục thành công!" : "Cập nhật danh mục thành công!");
        return LIST_URL;
    }

    @PostMapping("/delete/{id}")
    public String delete(@PathVariable("id") Long id, RedirectAttributes ra) {
        try {
            if (categoryService.findById(id).isEmpty()) {
                ra.addFlashAttribute("error", "Không tìm thấy danh mục!");
            } else {
                categoryService.deleteById(id);
                ra.addFlashAttribute("message", "Xóa danh mục thành công!");
            }
        } catch (DataIntegrityViolationException e) {
            ra.addFlashAttribute("error", "Không thể xóa danh mục đang được sử dụng!");
        }
        return LIST_URL;
    }
}