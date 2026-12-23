<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8"/>
    <title>反馈详情</title>
    <link rel="stylesheet" type="text/css" href="css/index.css"/>
</head>
<body>
<jsp:include page="menu.jsp"/>
<div class="index-content">
    <div class="index-content-operation">
        <a class="info-detail">反馈详情</a>
        <br>
        <br>
    </div>
    <br>
    <form>
        <table class="index-content-table-add" style="font-size: 18px;">
            <tr>
                <td>反馈人：<b>${vo.feedbackName}</b></td>
            </tr>
            <tr>
                <td>电话：<b>${vo.feedbackPhone}</b></td>
            </tr>
            <tr>
                <td>标题：<b>${vo.feedbackTitle}</b></td>
            </tr>
            <tr>
                <td>内容：<b>${vo.feedbackText}</b></td>
            </tr>
        </table>
        <br>
        <button type="button" class="btn btn-line btn-primary btn-sm" onclick="javascript:history.back(-1);">返回</button>
    </form>
</div>
</body>
</html>
