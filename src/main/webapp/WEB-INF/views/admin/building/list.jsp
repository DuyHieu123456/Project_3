<%--
  Created by IntelliJ IDEA.
  User: Duy Hieu
  Date: 7/6/2026
  Time: 3:15 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp"%>

<html>
<head>
    <title>Danh sách tòa nhà</title>
</head>
<body>
<div class="main-content">
    <div class="main-content-inner">
        <div class="page-content">
            <div class="row">
                <div class="col-xs-12 ">
                    <div class="widget-box ui-sortable-handle" style="opacity: 1;">
                        <div class="widget-header">
                            <h5 class="widget-title">Tìm Kiếm</h5>
                            <div class="widget-toolbar">
                                <a href="#" data-action="collapse">
                                    <i class="ace-icon fa fa-chevron-up"></i>
                                </a>
                            </div>
                        </div>
                        <div class="widget-body">
                            <div class="widget-main">
                                <form:form id="listForm" method="get" action="/admin/building-list" modelAttribute="buildingSearchRequest">
                                    <div class="row">
                                        <!-- Tên tòa nhà / Diện tích sàn -->
                                        <div class="form-group form-group-sm">
                                            <div class="col-xs-12">
                                                <div class="col-sm-6">
                                                    <label class="name">Tên tòa nhà</label>
                                                    <form:input path="name" class="form-control input-sm"/>
                                                </div>
                                                <div class="col-sm-6">
                                                    <label class="name">Diện tích sàn</label>
                                                    <form:input path="floorArea" class="form-control input-sm"/>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Quận / Phường / Đường -->
                                        <div class="form-group form-group-sm">
                                            <div class="col-xs-12">
                                                <div class="col-sm-2">
                                                    <label class="name">Quận</label>
                                                    <form:select class="form-control input-sm" path="district">
                                                        <form:option value="">--Chọn Quận--</form:option>
                                                        <form:options items="${district}"></form:options>
                                                    </form:select>
                                                </div>
                                                <div class="col-sm-5">
                                                    <label class="name">Phường</label>
                                                    <form:input path="ward" class="form-control input-sm"/>
                                                </div>
                                                <div class="col-sm-5">
                                                    <label class="name">Đường</label>
                                                    <form:input path="street" class="form-control input-sm"/>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Số tầng hầm / Hướng / Hạng -->
                                        <div class="form-group form-group-sm">
                                            <div class="col-xs-12">
                                                <div class="col-sm-4">
                                                    <label class="name">Số tầng hầm</label>
                                                    <form:input path="numberOfBasement" class="form-control input-sm"/>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label class="name">Hướng</label>
                                                    <form:input path="direction" class="form-control input-sm"/>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label class="name">Hạng</label>
                                                    <form:input path="level" class="form-control input-sm"/>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Diện tích từ / đến / Giá thuê từ / đến -->
                                        <div class="form-group form-group-sm">
                                            <div class="col-xs-12">
                                                <div class="col-sm-3">
                                                    <label class="name">Diện tích từ</label>
                                                    <form:input path="areaFrom" class="form-control input-sm"/>
                                                </div>
                                                <div class="col-sm-3">
                                                    <label class="name">Diện tích đến</label>
                                                    <form:input path="areaTo" class="form-control input-sm"/>
                                                </div>
                                                <div class="col-sm-3">
                                                    <label class="name">Giá thuê từ</label>
                                                    <form:input path="rentPriceFrom" class="form-control input-sm"/>
                                                </div>
                                                <div class="col-sm-3">
                                                    <label class="name">Giá thuê đến</label>
                                                    <form:input path="rentPriceTo" class="form-control input-sm"/>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Tên quản lý / SĐT quản lý / Nhân viên -->
                                        <div class="form-group form-group-sm">
                                            <div class="col-xs-12">
                                                <div class="col-sm-5">
                                                    <label class="name">Tên quản lý</label>
                                                    <form:input path="managerName" class="form-control input-sm"/>
                                                </div>
                                                <div class="col-sm-5">
                                                    <label class="name">Số điện thoại quản lý</label>
                                                    <form:input path="managerPhone" class="form-control input-sm"/>
                                                </div>
                                                <div class="col-sm-2">
                                                    <label class="name">Nhân viên</label>
                                                    <form:select class="form-control input-sm" path="staffId">
                                                        <form:option value="">--Chọn nhân viên--</form:option>
                                                        <form:options items="${listStaff}"></form:options>
                                                    </form:select>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Checkbox + Nút tìm kiếm cùng 1 hàng -->
                                        <div class="form-group form-group-sm">
                                            <div class="col-xs-12">
                                                <div class="col-sm-8">
                                                    <form:checkboxes path="typeCode" items="${typeCode}"></form:checkboxes>
                                                </div>
                                                <div class="col-sm-4" style="text-align:right;">
                                                    <button class="btn btn-sm btn-danger" id="btnSearchBuilding">
                                                        <i class="ace-icon glyphicon glyphicon-search"></i>
                                                        Tìm kiếm
                                                    </button>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </form:form>
                            </div>
                        </div>
                    </div>

                    <div class="pull-right">
                        <a href="/admin/building-edit">
                            <button class="btn btn-success" title="Thêm tòa nhà">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor"
                                     class="bi bi-building-add" viewBox="0 0 16 16">
                                    <path d="M12.5 16a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7m.5-5v1h1a.5.5 0 0 1 0 1h-1v1a.5.5 0 0 1-1 0v-1h-1a.5.5 0 0 1 0-1h1v-1a.5.5 0 0 1 1 0" />
                                    <path d="M2 1a1 1 0 0 1 1-1h10a1 1 0 0 1 1 1v6.5a.5.5 0 0 1-1 0V1H3v14h3v-2.5a.5.5 0 0 1 .5-.5H8v4H3a1 1 0 0 1-1-1z" />
                                    <path d="M4.5 2a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5z" />
                                </svg>
                            </button>
                        </a>
                        <button class="btn btn-danger" title="Xóa tòa nhà" id="btnDeleteBuilding">
                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor"
                                 class="bi bi-building-dash" viewBox="0 0 16 16">
                                <path d="M12.5 16a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7M11 12h3a.5.5 0 0 1 0 1h-3a.5.5 0 0 1 0-1" />
                                <path d="M2 1a1 1 0 0 1 1-1h10a1 1 0 0 1 1 1v6.5a.5.5 0 0 1-1 0V1H3v14h3v-2.5a.5.5 0 0 1 .5-.5H8v4H3a1 1 0 0 1-1-1z" />
                                <path d="M4.5 2a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5z" />
                            </svg>
                        </button>
                    </div>
                </div>
            </div>

            <!-- Bảng danh sách -->
            <div class="row">
                <div class="col-xs-12">
                    <div class="table-responsive">
                        <table id="tableList" class="table table-condensed table-striped table-bordered table-hover">
                            <thead>
                            <tr class="active">
                                <th class="text-center">
                                    <label class="pos-rel">
                                        <input type="checkbox" class="ace">
                                        <span class="lbl"></span>
                                    </label>
                                </th>
                                <th>Tên tòa nhà</th>
                                <th>Địa chỉ</th>
                                <th class="text-center">Số tầng hầm</th>
                                <th>Tên quản lý</th>
                                <th>SĐT quản lý</th>
                                <th class="text-center">D.Tích sàn</th>
                                <th class="text-center">D.Tích trống</th>
                                <th class="text-center">D.Tích thuê</th>
                                <th class="text-center">Phí môi giới</th>
                                <th class="text-center">Giá thuê</th>
                                <th class="text-center">Phí dịch vụ</th>
                                <th class="text-center">Thao tác</th>
                            </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${buildingSearchResponse}" var="building">
                                    <tr>
                                        <td class="text-center">
                                            <label class="pos-rel">
                                                <input type="checkbox" class="ace" value="${building.id}">
                                                <span class="lbl"></span>
                                            </label>
                                        </td>
                                        <td>${building.name}</td>
                                        <td>${building.address}</td>
                                        <td class="text-center">${building.numberOfBasement}</td>
                                        <td>${building.managerName}</td>
                                        <td>${building.managerPhone}</td>
                                        <td class="text-center">${building.floorArea}</td>
                                        <td class="text-center">${building.emptyArea}</td>
                                        <td class="text-center">${building.rentArea}</td>
                                        <td class="text-center">${building.brokerageFee}</td>
                                        <td class="text-center">${building.rentPrice}</td>
                                        <td class="text-center">${building.serviceFee}</td>
                                        <td class="text-center text-nowrap">
                                            <div class="btn-group btn-group-xs" role="group">
                                                <button type="button" class="btn btn-success"
                                                        title="Giao tòa nhà"
                                                        onclick="assignmentBuilding(${building.id})">
                                                    <i class="ace-icon glyphicon glyphicon-list"></i>
                                                </button>
                                                <a href="/admin/building-edit-${building.id}"
                                                   class="btn btn-info"
                                                   title="Sửa tòa nhà">
                                                    <i class="ace-icon fa fa-pencil bigger-120"></i>
                                                </a>
                                                <button type="button" class="btn btn-danger"
                                                        title="Xóa tòa nhà"
                                                        onclick="deleteBuilding(${building.id})">
                                                    <i class="ace-icon fa fa-trash-o bigger-120"></i>
                                                </button>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

        </div><!-- /.page-content -->
    </div>
</div><!-- /.main-content -->

<div id="assignmentBuildingModal" class="modal fade" role="dialog">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title center">Danh sách tòa nhà</h4>
            </div>
            <div class="modal-body" style="font-family: 'Times New Roman', Times, serif;">
                <table id="staffList" class="table table-striped table-bordered table-hover center">
                    <thead>
                    <tr>
                        <th class="center"><label class="pos-rel">Chọn</label></th>
                        <th class="center">Nhân Viên</th>
                    </tr>
                    </thead>
                    <tbody>
                    </tbody>
                </table>
                <input type="hidden" id="buildingId" value="">

            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default" id="btnassignmentBuilding">Giao tòa nhà</button>
                <button type="button" class="btn btn-default" data-dismiss="modal">Đóng</button>
            </div>
        </div>
    </div>
</div>
<script>
        function assignmentBuilding(buildingId) {
        loadStaff(buildingId)
        $(`#buildingId`).val(buildingId)
        $(`#assignmentBuildingModal`).modal();
    }

        function loadStaff(buildingId) {
        $.ajax({
            url: "/api/building/" + buildingId + "/staffs",
            type: "GET",
            dataType: 'json',
            success: function (response) {
                var row = '';
                $.each(response.data, function (index, item) {
                    row += '<tr>';
                    row += '<td class="text-center">' +
                        '<input type="checkbox" class="check-box-element" value="' + item.staffId + '" id="checkbox_' + item.staffId + '" ' + (item.checked ? 'checked' : '') + ' />' +
                        '</td>';
                    row += '<td class="text-center">' + item.fullName + '</td>';
                    row += '</tr>';
                });
                $('#staffList tbody').html(row);
            },
            error: function (response) {
                alert('Không tải được danh sách nhân viên!');
            }
        });
    }

        $('#btnassignmentBuilding').click(function(e){
        e.preventDefault();
        var data = {};
        data['buildingId'] = $('#buildingId').val();
        var staffs = $('#staffList').find('tbody input[type=checkbox]:checked').map(function(){
        return $(this).val();
    }).get();
        data['staffs'] = staffs;

        if(staffs.length === 0){
        alert('Vui lòng chọn ít nhất một nhân viên!');
        return;
    }

        $.ajax({
        url: "/api/building/assignment",
        type: "POST",
        data: JSON.stringify(data),
        contentType: "application/json",
        dataType: "json",
        success: function(response){
        $('#assignmentBuildingModal').modal('hide');
        alert('Giao tòa nhà thành công!');
        location.reload();
    },
        error: function(err){
        alert('Giao tòa nhà thất bại, vui lòng thử lại!');
    }
        });
    });

        $('#btnSearchBuilding').click(function (e){
    })

        function deleteBuilding(id){
        var buildingId = [id];
        confirmAndDelete(buildingId);
    }

        $('#btnDeleteBuilding').click(function(e){
        e.preventDefault();
        var buildingIds = $('#tableList').find('tbody input[type=checkbox]:checked').map(function(){
        return $(this).val();
    }).get();

        if(buildingIds.length === 0){
        alert('Vui lòng chọn ít nhất một tòa nhà để xóa!');
        return;
    }

        confirmAndDelete(buildingIds);
    });

        function confirmAndDelete(ids){
        if(confirm('Bạn có chắc muốn xóa ' + ids.length + ' tòa nhà đã chọn?')){
        deleteBuildings(ids);
    }
    }

        function deleteBuildings(data){
        $.ajax({
            type: "DELETE",
            url: "/api/building/" + data,
            data: JSON.stringify(data),
            contentType: "application/json",
            dataType: "JSON",
            success: function (respond) {
                alert('Đã xóa thành công!');
                location.reload();
            },
            error: function(respond){
                alert('Xóa thất bại, vui lòng thử lại!');
            }
        });
    }
</script>
</script>
</body>
</html>