<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8"/>
    <title>户籍详情</title>
    <link rel="stylesheet" type="text/css" href="css/index.css"/>
</head>
<body>
<jsp:include page="menu.jsp"/>
<div class="index-content">
    <div class="index-content-operation">
        <a class="info-detail">户籍详情</a>
        <br>
        <br>
    </div>
    <br>
    <form>
        <table class="index-content-table-add" style="font-size: 18px;">
            <tr>
                <td>姓名：<b>${vo.householdName}</b></td>
            </tr>
            <tr>
                <td>性别：
                    <b>${vo.householdSex}</b>
                </td>
            </tr>
            <tr>
                <td>电话：<b>${vo.householdPhone}</b></td>
            </tr>
            <tr>
                <td>所在区：<b>${vo.householdArea}</b></td>
            </tr>
            <tr>
                <td>房屋号：<b>${vo.householdHouseno}</b></td>
            </tr>
            <tr>
                <td>单元：<b>${vo.householdUnit}</b></td>
            </tr>
            <tr>
                <td>户型：<b>${vo.householdStyle}</b></td>
            </tr>
        </table>
        <br>
        <button type="button" class="btn btn-line btn-primary btn-sm" onclick="javascript:history.back(-1);">返回</button>
    </form>
</div>
</body>
</html>
