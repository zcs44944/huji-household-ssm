<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8"/>
    <title>修改迁出</title>
    <link rel="stylesheet" type="text/css" href="css/index.css"/>
</head>
<body>
<jsp:include page="menu.jsp"/>
<div class="index-content">
    <div class="index-content-operation">
        <a class="info-detail">修改迁出</a>
        <br>
        <br>
    </div>
    <br>
    <form action="outmigrationEdit" method="post" onsubmit="return check()">
        <input type="hidden" id="id" name="id" value="${vo.id}"/>
        
        <table class="index-content-table-add">
            <tr>
                <td width="12%">姓名：</td><td><input class="index-content-table-td-add" type="text" id="outmigrationName" name="outmigrationName" value="${vo.outmigrationName}"/></td>
            </tr>
            <tr>
                <td width="12%">性别：</td>
                <td>
                   <input name="outmigrationSex" type="radio" value="男" ${vo.outmigrationSex=='男'?'checked':''}/>&nbsp;&nbsp;&nbsp;男&nbsp;&nbsp;&nbsp;&nbsp;
                   <input name="outmigrationSex" type="radio" value="女" ${vo.outmigrationSex=='女'?'checked':''}/>&nbsp;&nbsp;&nbsp;女&nbsp;&nbsp;&nbsp;&nbsp;
                </td>
            </tr>
            <tr>
                <td width="12%">迁出金额：</td><td><input class="index-content-table-td-add" type="text" id="outmigrationPrice" name="outmigrationPrice" value="${vo.outmigrationPrice}"/></td>
            </tr>
            <tr>
                <td width="12%">缴费方式：</td><td><input class="index-content-table-td-add" type="text" id="outmigrationPayway" name="outmigrationPayway" value="${vo.outmigrationPayway}"/></td>
            </tr>
            <tr>
                <td width="12%">收费人员：</td><td><input class="index-content-table-td-add" type="text" id="outmigrationHandler" name="outmigrationHandler" value="${vo.outmigrationHandler}"/></td>
            </tr>
            <tr>
                <td width="12%">迁出时间：</td><td><input class="index-content-table-td-add" type="text" id="outmigrationTime" name="outmigrationTime" value="${vo.outmigrationTime}"/></td>
            </tr>
            <tr>
                <td width="12%">备注：</td><td><textarea id="immigrationText" name="immigrationText" style="width: 60%; height: 100px;padding: 0px 17px;" placeholder="请输入内容......">${vo.immigrationText}</textarea></td>
            </tr>
        </table>
        <br>
        <br>
        <br>
        &nbsp;&nbsp;&nbsp;<button type="submit" class="btn btn-line btn-primary btn-sm">提交</button>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<button type="button" class="btn btn-line btn-primary btn-sm" onclick="javascript:history.back(-1);">取消</button>
    </form>
</div>

</body>
<script type="text/javascript">
    //提交之前进行检查，如果return false，则不允许提交
    function check() {
        //根据ID获取值
        if (document.getElementById("outmigrationName").value.trim().length == 0) {
            alert("姓名不能为空!");
            return false;
        }
        if (document.getElementById("outmigrationPrice").value.trim().length == 0) {
            alert("迁出金额不能为空!");
            return false;
        }
        if (document.getElementById("outmigrationPayway").value.trim().length == 0) {
            alert("缴费方式不能为空!");
            return false;
        }
        if (document.getElementById("outmigrationHandler").value.trim().length == 0) {
            alert("收费人员不能为空!");
            return false;
        }
        if (document.getElementById("outmigrationTime").value.trim().length == 0) {
            alert("迁出时间不能为空!");
            return false;
        }
        return true;
    }
</script>
</html>
