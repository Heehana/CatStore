<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${param.reportTitle} - 报告格式</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/parameter.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
</head>
<body>
    <div class="page-header">
        <h1><i class="fas fa-chart-bar"></i> ${param.reportTitle}</h1>
    </div>
    
    <div class="form-container">
        <div class="form-header">
            <h1><i class="fas fa-cog"></i> 报告格式</h1>
            <p>请使用以下格式设置报告的日期范围: yyyy-mm-dd</p>
        </div>
        
        <form action="<c:url value='/adminController/displayReport'/>" method="post" class="parameter-form">
            <!-- Note the use of hidden fields to pass parameters -->
            <input type="hidden" name="reportName" value="${param.reportName}">
            <input type="hidden" name="reportTitle" value="${param.reportTitle}">
            
            <div class="input-group">
                <label for="startDate"><i class="fas fa-calendar-alt"></i> 开始日期</label>
                <input type="text" id="startDate" class="date-input" size="10" maxlength=10 
                       name="startDate" value="${currentYear}-01-01" required>
                <div class="date-example">
                    <i class="fas fa-info-circle"></i> 如: ${currentYear}-01-01 (January 1st)
                </div>
            </div>
            
            <div class="input-group">
                <label for="endDate"><i class="fas fa-calendar-check"></i> 结束日期</label>
                <input type="text" id="endDate" class="date-input" size="10" maxlength=10 
                       name="endDate" value="${currentYear}-12-31" required>
                <div class="date-example">
                    <i class="fas fa-info-circle"></i> 如: ${currentYear}-12-31 (December 31st)
                </div>
            </div>
            
            <div class="submit-btn-container">
                <button type="submit" class="btn-submit">
                    <i class="fas fa-play-circle"></i>生成报告
                </button>
            </div>
        </form>
        
        <div class="cat-mascot">
            <i class="fas fa-cat"></i>
        </div>
    </div>
    
    <jsp:include page="/common/footer.jsp" />
    
    <script>
        // 添加日期格式验证
        document.addEventListener('DOMContentLoaded', function() {
            const dateInputs = document.querySelectorAll('.date-input');
            
            dateInputs.forEach(input => {
                input.addEventListener('input', function() {
                    if (!/^\d{4}-\d{2}-\d{2}$/.test(this.value)) {
                        this.style.borderColor = 'red';
                        this.style.backgroundColor = '#fff0f0';
                    } else {
                        this.style.borderColor = '';
                        this.style.backgroundColor = '';
                    }
                });
            });
            
            // 添加日期选择器功能（可选，需要实际日期选择库）
            const today = new Date();
            const currentYear = today.getFullYear();
            
            dateInputs[0].addEventListener('focus', function() {
                this.value = this.value || `${currentYear}-01-01`;
            });
            
            dateInputs[1].addEventListener('focus', function() {
                this.value = this.value || `${currentYear}-12-31`;
            });
        });
    </script>
</body>
</html>