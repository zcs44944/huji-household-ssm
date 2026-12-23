<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8"/>
    <title>修改迁入</title>
    <link rel="stylesheet" type="text/css" href="css/index.css"/>
</head>
<body>
<jsp:include page="menu.jsp"/>
<div class="index-content">
    <div class="index-content-operation">
        <a class="info-detail">修改迁入</a>
        <br>
        <br>
    </div>
    <br>
    <form action="immigrationEdit" method="post" onsubmit="return check()">
        <input type="hidden" id="id" name="id" value="${vo.id}"/>
        
        <table class="index-content-table-add">
            <tr>
                <td width="12%">姓名：</td><td><input class="index-content-table-td-add" type="text" id="immigrationName" name="immigrationName" value="${vo.immigrationName}"/></td>
            </tr>
            <tr>
                <td width="12%">迁入编号：</td><td><input class="index-content-table-td-add" type="text" id="immigrationNo" name="immigrationNo" value="${vo.immigrationNo}"/></td>
            </tr>
            <tr>
                <td width="12%">迁入时间：</td><td><input class="index-content-table-td-add" type="text" id="immigrationTime" name="immigrationTime" value="${vo.immigrationTime}"/></td>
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
        if (document.getElementById("immigrationName").value.trim().length == 0) {
            alert("姓名不能为空!");
            return false;
        }
        if (document.getElementById("immigrationNo").value.trim().length == 0) {
            alert("迁入编号不能为空!");
            return false;
        }
        if (document.getElementById("immigrationTime").value.trim().length == 0) {
            alert("迁入时间不能为空!");
            return false;
        }
        return true;
    }
</script>
</html>
