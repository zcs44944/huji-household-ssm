<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8"/>
    <title>修改户籍</title>
    <link rel="stylesheet" type="text/css" href="css/index.css"/>
</head>
<body>
<jsp:include page="menu.jsp"/>
<div class="index-content">
    <div class="index-content-operation">
        <a class="info-detail">修改户籍</a>
        <br>
        <br>
    </div>
    <br>
    <form action="householdEdit" method="post" onsubmit="return check()">
        <input type="hidden" id="id" name="id" value="${vo.id}"/>
        
        <table class="index-content-table-add">
            <tr>
                <td width="12%">姓名：</td><td><input class="index-content-table-td-add" type="text" id="householdName" name="householdName" value="${vo.householdName}"/></td>
            </tr>
            <tr>
                <td width="12%">性别：</td>
                <td>
                   <input name="householdSex" type="radio" value="男" ${vo.householdSex=='男'?'checked':''}/>&nbsp;&nbsp;&nbsp;男&nbsp;&nbsp;&nbsp;&nbsp;
                   <input name="householdSex" type="radio" value="女" ${vo.householdSex=='女'?'checked':''}/>&nbsp;&nbsp;&nbsp;女&nbsp;&nbsp;&nbsp;&nbsp;
                </td>
            </tr>
            <tr>
                <td width="12%">电话：</td><td><input class="index-content-table-td-add" type="text" id="householdPhone" name="householdPhone" value="${vo.householdPhone}"/></td>
            </tr>
            <tr>
                <td width="12%">所在区：</td><td><input class="index-content-table-td-add" type="text" id="householdArea" name="householdArea" value="${vo.householdArea}"/></td>
            </tr>
            <tr>
                <td width="12%">房屋号：</td><td><input class="index-content-table-td-add" type="text" id="householdHouseno" name="householdHouseno" value="${vo.householdHouseno}"/></td>
            </tr>
            <tr>
                <td width="12%">单元：</td><td><input class="index-content-table-td-add" type="text" id="householdUnit" name="householdUnit" value="${vo.householdUnit}"/></td>
            </tr>
            <tr>
                <td width="12%">户型：</td><td><input class="index-content-table-td-add" type="text" id="householdStyle" name="householdStyle" value="${vo.householdStyle}"/></td>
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
        if (document.getElementById("householdName").value.trim().length == 0) {
            alert("姓名不能为空!");
            return false;
        }
        if (document.getElementById("householdPhone").value.trim().length == 0) {
            alert("电话不能为空!");
            return false;
        }
        if (document.getElementById("householdArea").value.trim().length == 0) {
            alert("所在区不能为空!");
            return false;
        }
        if (document.getElementById("householdHouseno").value.trim().length == 0) {
            alert("房屋号不能为空!");
            return false;
        }
        if (document.getElementById("householdUnit").value.trim().length == 0) {
            alert("单元不能为空!");
            return false;
        }
        if (document.getElementById("householdStyle").value.trim().length == 0) {
            alert("户型不能为空!");
            return false;
        }
        return true;
    }
</script>
</html>
