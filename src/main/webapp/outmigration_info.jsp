<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8"/>
    <title>迁出详情</title>
    <link rel="stylesheet" type="text/css" href="css/index.css"/>
</head>
<body>
<jsp:include page="menu.jsp"/>
<div class="index-content">
    <div class="index-content-operation">
        <a class="info-detail">迁出详情</a>
        <br>
        <br>
    </div>
    <br>
    <form>
        <table class="index-content-table-add" style="font-size: 18px;">
            <tr>
                <td>姓名：<b>${vo.outmigrationName}</b></td>
            </tr>
            <tr>
                <td>性别：
                    <b>${vo.outmigrationSex}</b>
                </td>
            </tr>
            <tr>
                <td>迁出金额：<b>${vo.outmigrationPrice}</b></td>
            </tr>
            <tr>
                <td>缴费方式：<b>${vo.outmigrationPayway}</b></td>
            </tr>
            <tr>
                <td>收费人员：<b>${vo.outmigrationHandler}</b></td>
            </tr>
            <tr>
                <td>迁出时间：<b>${vo.outmigrationTime}</b></td>
            </tr>
            <tr>
                <td>备注：<b>${vo.immigrationText}</b></td>
            </tr>
        </table>
        <br>
        <button type="button" class="btn btn-line btn-primary btn-sm" onclick="javascript:history.back(-1);">返回</button>
    </form>
</div>
</body>
</html>
