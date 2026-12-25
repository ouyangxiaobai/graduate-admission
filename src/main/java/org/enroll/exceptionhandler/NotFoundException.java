import org.springframework.boot.web.servlet.error.ErrorController;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;

//package org.enroll.exceptionhandler;/**
// * author:杨永强
// * number:20120018
// */
//
//import org.springframework.boot.web.servlet.error.ErrorController;
//import org.springframework.stereotype.Controller;
//import org.springframework.ui.ModelMap;
//import org.springframework.web.bind.annotation.RequestMapping;
//
///**
// * <p>
// * 树型代码表 服务实现类
// * </p>
// *
// * @author yyq
// * @since 2022-04-30
// */
//
//@Controller
//public class NotFoundException implements ErrorController {
//
//    @Override
//    public String getErrorPath() {
//        return "/error";
//    }
//
//    @RequestMapping("/error")
//    public String error(ModelMap map){
//        map.addAttribute("message", "404 not found link！");
//        return "uploadStatus";
//    }
//
//}