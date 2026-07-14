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
    <title>Thêm tòa nhà</title>
</head>
<body>

<div class="main-content" id="main-container">
    <div class="main-content">
        <div class="main-content-inner">
            <div class="breadcrumbs" id="breadcrumbs">
                <script type="text/javascript">
                    try { ace.settings.check('breadcrumbs', 'fixed') } catch (e) { }
                </script>

                <ul class="breadcrumb">
                    <li>
                        <i class="ace-icon fa fa-home home-icon"></i>
                        <a href="#">Home</a>
                    </li>
                    <li class="active">Dashboard</li>
                </ul><!-- /.breadcrumb -->
            </div>

            <div class="page-content">

                <div class="page-header">
                    <h1 style="font-family: 'Times New Roman', Times, serif;">
                        Thêm tòa nhà
                    </h1>
                </div><!-- /.page-header -->

                <!-- Bảng danh sách -->
                <div class="row" style="font-family: 'Times New Roman', Times, serif;">
                    <div class="col-xs-12">
                <form:form class="form-horizontal" modelAttribute="buildingEdit" id="form-edit">

                    <div class="form-group">
                        <label class="col-xs-3">Tên tòa nhà</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="name" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Quận</label>
                        <div class="col-xs-9">
                            <form:select class="form-control" id="districtid" path="district">
                                <form:option value="">--Chọn Quận--</form:option>
                                <form:options items="${district}" />
                            </form:select>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Phường</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="ward" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Đường</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="street" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Kết cấu</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="structure" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Số tầng hầm</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" type="number" path="numberOfBasement" min="0" step="1" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Diện tích sàn</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" type="number" path="floorArea" min="0" step="0.01" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Hướng</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="direction" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Hạng</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="level" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Diện tích thuê</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="rentArea" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Giá thuê</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" type="number" path="rentPrice" min="0" step="1" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Mô tả giá</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="rentPriceDescription" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Phí dịch vụ</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="serviceFee" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Phí ô tô</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="carFee" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Phí mô tô</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="motoFee" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Phí ngoài giờ</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="overtimeFee" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Tiền điện</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="electricityFee" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Đặt cọc</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="deposit" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Thanh toán</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="payment" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Thời hạn thuê</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="rentTime" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Thời gian trang trí</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="decorationTime" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Tên quản lý</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="managerName" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">SĐT quản lý</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" type="tel" path="managerPhone" pattern="[0-9]*" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Phí môi giới</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" type="number" path="brokerageFee" min="0" step="0.01" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Loại tòa nhà</label>
                        <div class="col-xs-9">
                            <form:checkboxes path="typeCode" items="${typeCode}" element="label" cssClass="checkbox-inline" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Ghi chú</label>
                        <div class="col-xs-9">
                            <form:textarea class="form-control" path="note" rows="3" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3">Hình đại diện</label>
                        <div class="col-xs-9">
                            <input type="file" id="image" name="image" />
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3">Hình đại diện</label>
                        <div class="col-xs-9">
                            <form:hidden class="form-control" path="id" min="0"  />
                        </div>
                    </div>


                    <div class="form-group">
                        <div class="col-xs-offset-3 col-xs-9">
                            <c:if test="${not empty buildingEdit.id}">
                                <button type="button" class="btn btn-primary" id="btnAddBuilding">
                                    Cập nhật tòa nhà
                                </button>
                                <a type="button" class="btn btn-primary" href="/admin/building-list">
                                    Hủy thao tác
                                </a>
                            </c:if>

                            <c:if test="${empty buildingEdit.id}">
                                <button type="button" class="btn btn-primary" id="btnAddBuilding">
                                    Thêm mới
                                </button>
                                <a type="button" class="btn btn-primary" href="/admin/building-list">
                                    Hủy thao tác
                                </a>
                            </c:if>
                        </div>
                    </div>

                </form:form>
                </div>
                </div><!-- /.span -->

            </div><!-- /.page-content -->
        </div>
    </div><!-- /.main-content -->

    <a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse">
        <i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
    </a>
</div><!-- /.main-container -->
<script>
        $('#btnAddBuilding').click(function(){
        var data = {};
        var typeCode = [];
        var formData = $('#form-edit').serializeArray();
        $.each(formData, function(i, v){
        if(v.name != 'typeCode'){
        data["" + v.name + ""] = v.value;
    } else {
        typeCode.push(v.value);
    }
    })
        data['typeCode'] = typeCode;

        if(typeCode.length === 0){
        alert('Vui lòng chọn ít nhất một loại tòa nhà!');
        return;
    }

        addOrUpdateBuilding(data);
    });

        function addOrUpdateBuilding(data){
        $.ajax({
            url: '/api/building',
            method: 'POST',
            data: JSON.stringify(data),
            contentType: 'application/json',
            // dataType: 'json',
            success: function(response) {
                alert('Lưu thông tin tòa nhà thành công!');
                window.location.href = "/admin/building-list";
            },
            error: function(err) {
                alert('Đã có lỗi xảy ra, vui lòng thử lại!');
            }
        });
    }
</script>

</script>
</body>
</html>
