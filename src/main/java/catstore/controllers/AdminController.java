package catstore.controllers;

import catstore.data.ReportDB;
import catstore.data.InvoiceDB;
import catstore.data.ProductDB;

import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.ss.usermodel.Workbook;

import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import catstore.business.*;

@WebServlet("/adminController/*")
@MultipartConfig(
	    fileSizeThreshold = 1024 * 1024 * 5,   // 5MB
	    maxFileSize = 1024 * 1024 * 10,        // 10MB
	    maxRequestSize = 1024 * 1024 * 20      // 20MB
	)
public class AdminController extends HttpServlet {

    @Override
    public void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException, ServletException {

        String requestURI = request.getRequestURI();
        String url = "/admin";
        if (requestURI.endsWith("/displayInvoices")) {
            url = displayInvoices(request, response);
        } else if (requestURI.endsWith("/processInvoice")) {
            url = processInvoice(request, response);
        } else if (requestURI.endsWith("/displayReport")) {
            displayReport(request, response);
        }else if(requestURI.endsWith("/addProduct")) {
            addProduct(request, response);
        }

        getServletContext()
                .getRequestDispatcher(url)
                .forward(request, response);
    }

    @Override
    public void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException, ServletException {

        String requestURI = request.getRequestURI();
        String url = "/admin";
        if (requestURI.endsWith("/displayInvoice")) {
            url = displayInvoice(request, response);
        } else if (requestURI.endsWith("/displayInvoices")) {
            url = displayInvoices(request, response);
        } else if(requestURI.endsWith("/deleteProduct")) {
            url = deleteProduct(request, response);
        }

        getServletContext()
                .getRequestDispatcher(url)
                .forward(request, response);
    }
    
    // 删除商品的方法
    private String deleteProduct(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String productCode = request.getParameter("productCode");

        ProductDB productDB = new ProductDB();
        boolean success = productDB.deleteProduct(productCode);
        
        if (success) {
            response.sendRedirect("adminProducts.jsp?deleted=1");
        } else {
            response.sendRedirect("adminProducts.jsp?error=delete_failed");
        }
        
        return null; // 由于使用了重定向，返回值为 null
    }
    
    //增加商品的方法
   private void addProduct (HttpServletRequest request, HttpServletResponse response)
        throws IOException, ServletException {
	        // 获取表单数据
	          String ProductCode = request.getParameter("ProductCode");
	    	  String name = request.getParameter("name");
	          String price = request.getParameter("price");
	          String originalPrice = request.getParameter("originalPrice");
	          String discountTag = request.getParameter("discountTag");
	          String description = request.getParameter("description");
	          String category = request.getParameter("category");
	        
	        Part filePart = request.getPart("image");
	        // 文件类型检查
	        String contentType = filePart.getContentType();
	        if (!contentType.equals("image/jpeg") && !contentType.equals("image/png")) {
	            request.setAttribute("error", "只允许上传JPG或PNG图片");
	            request.getRequestDispatcher("addProduct.jsp").forward(request, response);
	            return;
	        }

	        // 文件大小限制（2MB）
	        if (filePart.getSize() > 2097152) {
	            request.setAttribute("error", "图片大小不能超过2MB");
	            request.getRequestDispatcher("addProduct.jsp").forward(request, response);
	            return;
	        }
	        
	        // 处理文件上传
	        String fileName = System.currentTimeMillis() + "_" + new File(filePart.getSubmittedFileName()).getName();
	        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
	        File uploadDir = new File(uploadPath);
	        if (!uploadDir.exists()) uploadDir.mkdir();
	        try {
	            filePart.write(uploadPath + File.separator + fileName);
	        } catch (Exception e) {
	            request.setAttribute("error", "文件上传失败");
	            request.getRequestDispatcher("addProduct.jsp").forward(request, response);
	            return;
	        }
	        // 创建商品对象
	        Product product = new Product();
	        product.setCode(ProductCode);
	        product.setName(name);
	        product.setPrice(Double.parseDouble(price));  // 转换为double类型
	        product.setOriginalPrice(Double.parseDouble(originalPrice)); // 转换为double类型
	        product.setDiscountTag(discountTag);
	        product.setDescription(description);
	        product.setCategory(category);
	        product.setImage("uploads/" + fileName);
	        
	        // 保存到数据库
	        ProductDB productDB = new ProductDB();
	        boolean success = productDB.addProduct(product);
	        
	        if (success) {
	            response.sendRedirect("adminProduct.jsp?success=1");
	        } else {
	            request.setAttribute("error", "添加商品失败");
	            request.getRequestDispatcher("addProduct.jsp").forward(request, response);
	        }	       
}


    private String displayInvoices(HttpServletRequest request,
            HttpServletResponse response) throws IOException {

        List<Invoice> unprocessedInvoices
                = InvoiceDB.selectUnprocessedInvoices();
        
        String url;
        if (unprocessedInvoices != null) {
            if (unprocessedInvoices.size() <= 0) {
                unprocessedInvoices = null;
            }
        }
        
        HttpSession session = request.getSession();
        session.setAttribute("unprocessedInvoices", unprocessedInvoices);
        url = "/admin/invoices.jsp";
        return url;
    }
    
    private String displayInvoice(HttpServletRequest request,
            HttpServletResponse response) {

        HttpSession session = request.getSession();

        String invoiceNumberString = request.getParameter("invoiceNumber");
        int invoiceNumber = Integer.parseInt(invoiceNumberString);
        List<Invoice> unprocessedInvoices = (List<Invoice>) 
                session.getAttribute("unprocessedInvoices");

        Invoice invoice = null;
        for (Invoice unprocessedInvoice : unprocessedInvoices) {
            invoice = unprocessedInvoice;
            if (invoice.getInvoiceNumber() == invoiceNumber) {
                break;
            }
        }

        session.setAttribute("invoice", invoice);

        return "/admin/invoice.jsp";
    }

    private String processInvoice(HttpServletRequest request,
            HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();

        Invoice invoice = (Invoice) session.getAttribute("invoice");
        InvoiceDB.update(invoice);

        return "/adminController/displayInvoices";
    }
    
    private void displayReport(HttpServletRequest request,
            HttpServletResponse response) throws IOException {

        String reportName = request.getParameter("reportName");
        String startDate = request.getParameter("startDate");
        String endDate = request.getParameter("endDate");
        
        Workbook workbook; //声明 Excel 工作簿对象
        if (reportName.equalsIgnoreCase("userEmail")) {
            workbook = ReportDB.getUserEmail(); //获取用户邮箱数据
        } else if (reportName.equalsIgnoreCase("downloadDetail")) {
            workbook = ReportDB.getDownloadDetail(startDate, endDate);
        } else {
            workbook = new HSSFWorkbook();
        }
        //设置下载响应头
        response.setHeader("content-disposition", 
                "attachment; filename=" + reportName + ".xls"); //1.控制浏览器2.强制浏览器下载而非直接打开3.文件名
        try (OutputStream out = response.getOutputStream()) {//获取响应输出流
            workbook.write(out);                             //将表格数据写入输出流
        }
    }
}