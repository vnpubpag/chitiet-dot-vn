<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-BCTC99_LT_Nam">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc_BCTC99_Nam">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template> <br/>

			</table>
		</div>
	</xsl:template><xsl:template name="BieuNguDatNuoc_BCTC99_Nam">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		
		
		<table>
				
				
				<table class="ttinnnt_table">
				<tr>
					<td class="align-c" rowSpan="2">
					<b>Đơn vị báo cáo: <xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></b>
					
					
					 <br/>Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>, <xsl:value-of select="$ttkthue/NNT/phuongXa"/>, <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
					<tr>
			<td style="width:30%;text-align:center">
				<b>Mẫu số B01 - DN</b>

<br/><i>(Kèm theo Thông tư số 99/2025/TT-BTC ngày 27 tháng 10 năm 2025 của Bộ trưởng Bộ Tài chính)</i>
				
            </td>
		
		</tr>
					
				</tr>
				
				<tr>
				<td class="align-c" colspan="2">
					<br/>		
		<b>
						BÁO CÁO TÌNH HÌNH TÀI CHÍNH
						 </b>
						
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					<i>
					Tại ngày <xsl:value-of select="ihtkk:stringDatetime($denNgay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($denNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($denNgay,'yyyy')"/>
						</i>
					</td>
					
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					
					<b><i>(Áp dụng cho doanh nghiệp đáp ứng giả định hoạt động liên tục)</i></b>
					</td>
				</tr>
				
			</table>
			</table>
		
		
	</xsl:template><xsl:template name="tkhaiHeader-BCTC99_KLT_Nam">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc_BCTC99_KLT_Nam">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template> <br/>

			</table>
		</div>
	</xsl:template><xsl:template name="BieuNguDatNuoc_BCTC99_KLT_Nam">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		
		
		<table>
				
				
				<table class="ttinnnt_table">
				<tr>
					<td class="align-c" rowSpan="2">
					<b>Đơn vị báo cáo: <xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></b>
					
					
					 <br/>Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>, <xsl:value-of select="$ttkthue/NNT/phuongXa"/>, <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
					<tr>
			<td style="width:30%;text-align:center">
				<b>Mẫu số B01 - DNKLT</b>

<br/><i>(Kèm theo Thông tư số 99/2025/TT-BTC ngày 27 tháng 10 năm 2025 của Bộ trưởng Bộ Tài chính)</i>
				
            </td>
		
		</tr>
					
				</tr>
				
				<tr>
				<td class="align-c" colspan="2">
					<br/>		
		<b>
						BÁO CÁO TÌNH HÌNH TÀI CHÍNH
						 </b>
						
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					<i>
					Tại ngày <xsl:value-of select="ihtkk:stringDatetime($denNgay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($denNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($denNgay,'yyyy')"/>
					</i>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					
					<b><i>(Áp dụng cho doanh nghiệp không đáp ứng giả định hoạt động liên tục)</i></b>
					</td>
				</tr>
				
			</table>
			</table>
		
		
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC99">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
		<table width="100%">
            <td class="align-c" width="30%">								
                                    <b>NGƯỜI LẬP</b><br/>(Ký, họ tên) 
									
									<br/><br/><br/>
									<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongLienTuc = 'true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongLienTuc = '1'">
									<xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/nguoiLapBieu"/>
									</xsl:if>
									<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongKhongLienTuc = 'true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongKhongLienTuc = '1'">
									<xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/nguoiLapBieu"/>
									</xsl:if>
									<br/>
			</td>       
			<td class="align-c" width="30%">								
                                    <b>KẾ TOÁN TRƯỞNG</b><br/>(Ký, họ tên) 
									
									<br/><br/><br/>
									<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongLienTuc = 'true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongLienTuc = '1'">
									<xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/keToanTruong"/>
									</xsl:if>
									<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongKhongLienTuc = 'true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongKhongLienTuc = '1'">
									<xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/keToanTruong"/>
									</xsl:if>
									<br/>
			</td>       
            <td class="align-c" width="40%">								
                                    <i>Phê duyệt, ngày 
									<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongLienTuc = 'true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongLienTuc = '1'">
									<xsl:value-of select="ihtkk:stringDatetime($tkchinh/BCTHTC_HoatDongLienTuc/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/BCTHTC_HoatDongLienTuc/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/BCTHTC_HoatDongLienTuc/ngayLap,'yyyy')"/>
									</xsl:if>
									<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongKhongLienTuc = 'true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongKhongLienTuc = '1'">
									<xsl:value-of select="ihtkk:stringDatetime($tkchinh/BCTHTC_HoatDongKhongLienTuc/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/BCTHTC_HoatDongKhongLienTuc/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/BCTHTC_HoatDongKhongLienTuc/ngayLap,'yyyy')"/>
									</xsl:if>
									</i><br/>
									<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b><br/><i>(Ký, họ tên, đóng dấu) </i>
								
									<br/><br/><br/>
									<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongLienTuc = 'true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongLienTuc = '1'">
									<xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/giamDoc"/>
									</xsl:if>
									<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongKhongLienTuc = 'true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongKhongLienTuc = '1'">
									<xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/giamDoc"/>
									</xsl:if>
									<br/>
			</td>
	    </table>		
				
		</div>
	</xsl:template>    
  
 
 	<xsl:template match="/">
	<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongLienTuc = 'true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongLienTuc = '1'">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 99/2025/TT-BTC ngày 27 tháng 10 năm 2025 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader-BCTC99_LT_Nam">
		<xsl:with-param name="mauTKhai" select="'Mẫu số B01 - DN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
 

 
<!-- BẢNG CÂN ĐỐI KẾ TOÁN Áp dụng cho doanh nghiệp đáp ứng giả định hoạt động liên tục --> 
 
<div class="ndungtkhai_div">
<div class="content">

<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
            <td class="align-c"><b>TÀI SẢN</b></td>
            <td class="align-c"><b>Mã số</b></td>
            <td class="align-c"><b>Thuyết minh</b></td>
            <td class="align-c"><b>Số cuối năm</b></td>
            <td class="align-c"><b>Số đầu năm</b></td>
        </tr>
        <tr>
            <td class="align-c"><b>1</b></td>
            <td class="align-c"><b>2 </b></td>
            <td class="align-c"><b>3 </b></td>
            <td class="align-c"><b>4 </b></td>
            <td class="align-c"><b>5 </b></td>
        </tr>
      
        
<!-- A - TÀI SẢN -->
        
        <tr>
            <td><b>A - TÀI SẢN NGẮN HẠN</b></td>
            <td class="align-c"><b>100</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct100"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct100"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct100"/></b></td>
        </tr>
        <tr>
            <td><b>I. Tiền và các khoản tương đương tiền</b></td>
            <td class="align-c"><b>110</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct110"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct110"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct110"/></b></td>
        </tr>
        <tr>
            <td>1. Tiền</td>
            <td class="align-c">111</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct111"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct111"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct111"/></td>
        </tr>
        <tr>
            <td>2. Các khoản tương đương tiền</td>
            <td class="align-c">112</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct112"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct112"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct112"/></td>
        </tr>
        <tr>
            <td><b>II. Đầu tư tài chính ngắn hạn</b></td>
            <td class="align-c"><b>120</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct120"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct120"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct120"/></b></td>
        </tr>
        <tr>
            <td>1. Chứng khoán kinh doanh</td>
            <td class="align-c">121</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct121"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct121"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct121"/></td>
        </tr>
        <tr>
            <td>2. Dự phòng giảm giá chứng khoán kinh doanh (*)</td>
            <td class="align-c">122</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct122"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct122"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct122"/></td>
        </tr>
        <tr>
            <td>3. Đầu tư nắm giữ đến ngày đáo hạn ngắn hạn</td>
            <td class="align-c">123</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct123"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct123"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct123"/></td>
        </tr>
		<tr>
            <td>4. Dự phòng đầu tư nắm giữ đến ngày đáo hạn ngắn hạn (*)</td>
            <td class="align-c">124</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct124"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct124"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct124"/></td>
        </tr>
		<tr>
            <td>5. Đầu tư ngắn hạn khác</td>
            <td class="align-c">125</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct125"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct125"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct125"/></td>
        </tr>
		
        <tr>
            <td>6. Dự phòng tổn thất các khoản đầu tư ngắn hạn khác (*)</td>
            <td class="align-c">126</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct126"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct126"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct126"/></td>
        </tr>
		<tr>
            <td><b>III. Các khoản phải thu ngắn hạn</b></td>
            <td class="align-c"><b>130</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct130"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct130"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct130"/></b></td>
        </tr>
		<tr>
            <td>1. Phải thu ngắn hạn của khách hàng</td>
            <td class="align-c">131</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct131"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct131"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct131"/></td>
        </tr>
		<tr>
            <td>2. Trả trước cho người bán ngắn hạn</td>
            <td class="align-c">132</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct132"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct132"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct132"/></td>
        </tr>
		<tr>
            <td>3. Phải thu nội bộ ngắn hạn</td>
            <td class="align-c">133</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct133"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct133"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct133"/></td>
        </tr>
		<tr>
            <td>4. Phải thu theo tiến độ hợp đồng xây dựng</td>
            <td class="align-c">134</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct134"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct134"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct134"/></td>
        </tr>
		<tr>
            <td>5. Phải thu ngắn hạn khác</td>
            <td class="align-c">135</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct135"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct135"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct135"/></td>
        </tr>
		<tr>
            <td>6. Dự phòng phải thu ngắn hạn khó đòi (*)</td>
            <td class="align-c">136</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct136"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct136"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct136"/></td>
        </tr>
		<tr>
            <td>7. Tài sản thiếu chờ xử lý</td>
            <td class="align-c">137</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct137"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct137"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct137"/></td>
        </tr>
		<tr>
            <td><b>IV. Hàng tồn kho</b></td>
            <td class="align-c"><b>140</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct140"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct140"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct140"/></b></td>
        </tr>
        <tr>
            <td>1. Hàng tồn kho</td>
            <td class="align-c">141</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct141"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct141"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct141"/></td>
        </tr>
		<tr>
            <td>2. Dự phòng giảm giá hàng tồn kho (*)</td>
            <td class="align-c">142</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct142"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct142"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct142"/></td>
        </tr>
		
        <tr>
            <td><b>V. Tài sản sinh học ngắn hạn</b></td>
            <td class="align-c"><b>150</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct150"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct150"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct150"/></b></td>
        </tr>
		<tr>
            <td>1. Súc vật nuôi lấy sản phẩm một lần ngắn hạn</td>
            <td class="align-c">151</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct151"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct151"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct151"/></td>
        </tr>
        <tr>
            <td>2. Cây trồng theo mùa vụ hoặc lấy sản phẩm một lần ngắn hạn</td>
            <td class="align-c">152</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct152"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct152"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct152"/></td>
        </tr>
        <tr>
            <td>3. Dự phòng tổn thất tài sản sinh học ngắn hạn (*)</td>
            <td class="align-c">153</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct153"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct153"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct153"/></td>
        </tr>
       <tr>
            <td><b>VI. Tài sản ngắn hạn khác</b></td>
            <td class="align-c"><b>160</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct160"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct160"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct160"/></b></td>
        </tr>
        <tr>
            <td>1. Chi phí chờ phân bổ ngắn hạn</td>
            <td class="align-c">161</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct161"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct161"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct161"/></td>
        </tr>
          <tr>
            <td>2. Thuế GTGT được khấu trừ</td>
            <td class="align-c">162</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct162"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct162"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct162"/></td>
        </tr>   
        <tr>
            <td>3. Thuế và các khoản khác phải thu Nhà nước</td>
            <td class="align-c">163</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct163"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct163"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct163"/></td>
        </tr>
		<tr>
            <td>4. Giao dịch mua bán lại trái phiếu Chính phủ</td>
            <td class="align-c">164</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct164"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct164"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct164"/></td>
        </tr>
		<tr>
            <td>5. Tài sản ngắn hạn khác</td>
            <td class="align-c">165</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct165"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct165"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct165"/></td>
        </tr>
		
        <tr>
            <td><b>B - TÀI SẢN DÀI HẠN</b></td>
            <td class="align-c"><b>200</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct200"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct200"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct200"/></b></td>
        </tr>
		<tr>
            <td><b>I. Các khoản phải thu dài hạn</b></td>
            <td class="align-c"><b>210</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct210"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct210"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct210"/></b></td>
        </tr>
		<tr>
            <td>1. Phải thu dài hạn của khách hàng</td>
            <td class="align-c">211</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct211"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct211"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct211"/></td>
        </tr>
		
		<tr>
            <td>2. Trả trước cho người bán dài hạn</td>
            <td class="align-c">212</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct212"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct212"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct212"/></td>
        </tr>
		<tr>
            <td>3. Vốn kinh doanh ở đơn vị trực thuộc</td>
            <td class="align-c">213</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct213"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct213"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct213"/></td>
        </tr>
		<tr>
            <td>4. Phải thu nội bộ dài hạn</td>
            <td class="align-c">214</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct214"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct214"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct214"/></td>
        </tr>
		
		<tr>
            <td>5. Phải thu dài hạn khác</td>
            <td class="align-c">215</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct215"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct215"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct215"/></td>
        </tr>
		<tr>
            <td>6. Dự phòng phải thu dài hạn khó đòi (*)</td>
            <td class="align-c">216</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct216"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct216"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct216"/></td>
        </tr>
		<tr>
            <td><b>II. Tài sản cố định</b></td>
            <td class="align-c"><b>220</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct220"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct220"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct220"/></b></td>
        </tr>
		
		<tr>
            <td>1. Tài sản cố định hữu hình</td>
            <td class="align-c">221</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct221"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct221"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct221"/></td>
        </tr>
		<tr>
            <td>- Nguyên giá</td>
            <td class="align-c">222</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct222"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct222"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct222"/></td>
        </tr>
		<tr>
            <td>- Giá trị hao mòn lũy kế (*)</td>
            <td class="align-c">223</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct223"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct223"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct223"/></td>
        </tr>
		<tr>
            <td>2. Tài sản cố định thuê tài chính</td>
            <td class="align-c">224</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct224"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct224"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct224"/></td>
        </tr>
		<tr>
            <td>- Nguyên giá</td>
            <td class="align-c">225</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct225"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct225"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct225"/></td>
        </tr>
		<tr>
            <td>- Giá trị hao mòn lũy kế (*)</td>
            <td class="align-c">226</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct226"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct226"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct226"/></td>
        </tr>
		<tr>
            <td>3. Tài sản cố định vô hình</td>
            <td class="align-c">227</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct227"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct227"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct227"/></td>
        </tr>
		<tr>
            <td>- Nguyên giá</td>
            <td class="align-c">228</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct228"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct228"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct228"/></td>
        </tr>
        	<tr>
            <td>- Giá trị hao mòn lũy kế (*)</td>
            <td class="align-c">229</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct229"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct229"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct229"/></td>
        </tr>
        <tr>
            <td><b>III. Tài sản sinh học dài hạn</b></td>
            <td class="align-c"><b>230</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct230"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct230"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct230"/></b></td>
        </tr>
        	<tr>
            <td>1. Súc vật nuôi cho sản phẩm định kỳ</td>
            <td class="align-c">231</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct231"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct231"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct231"/></td>
        </tr>
       <tr>
            <td>a) Súc vật nuôi cho sản phẩm định kỳ chưa đến giai đoạn trưởng thành</td>
            <td class="align-c">232</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct232"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct232"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct232"/></td>
        </tr>
        <tr>
            <td>b) Súc vật nuôi cho sản phẩm định kỳ đến giai đoạn trưởng thành</td>
            <td class="align-c">233</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct233"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct233"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct233"/></td>
        </tr>
        <tr>
            <td>- Nguyên giá</td>
            <td class="align-c">234</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct234"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct234"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct234"/></td>
        </tr>
        <tr>
            <td>- Giá trị khấu hao lũy kế (*)</td>
            <td class="align-c">235</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct235"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct235"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct235"/></td>
        </tr>
        
        <tr>
            <td>2. Súc vật nuôi lấy sản phẩm một lần dài hạn</td>
            <td class="align-c">236</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct236"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct236"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct236"/></td>
        </tr>
        <tr>
            <td>3. Cây trồng theo mùa vụ hoặc lấy sản phẩm một lần dài hạn</td>
            <td class="align-c">237</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct237"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct237"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct237"/></td>
        </tr>
        <tr>
            <td>4. Dự phòng tổn thất tài sản sinh học dài hạn (*)</td>
            <td class="align-c">238</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct238"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct238"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct238"/></td>
        </tr>
        <tr>
            <td>IV. Bất động sản đầu tư</td>
            <td class="align-c">240</td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct240"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct240"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct240"/></b></td>
        </tr>
        <tr>
            <td>- Nguyên giá</td>
            <td class="align-c">241</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct241"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct241"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct241"/></td>
        </tr>
        <tr>
            <td>- Giá trị hao mòn lũy kế (*)</td>
            <td class="align-c">242</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct242"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct242"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct242"/></td>
        </tr>
        <tr>
            <td><b>V. Tài sản dở dang dài hạn</b></td>
            <td class="align-c"><b>250</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct250"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct250"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct250"/></b></td>
        </tr>
        <tr>
            <td>1. Chi phí sản xuất, kinh doanh dở dang dài hạn</td>
            <td class="align-c">251</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct251"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct251"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct251"/></td>
        </tr>
        <tr>
            <td>2. Chi phí xây dựng cơ bản dở dang</td>
            <td class="align-c">252</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct252"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct252"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct252"/></td>
        </tr>
        <tr>
            <td><b>VI. Đầu tư tài chính dài hạn</b></td>
            <td class="align-c"><b>260</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct260"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct260"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct260"/></b></td>
        </tr>
       <tr>
            <td>1. Đầu tư vào công ty con</td>
            <td class="align-c">261</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct261"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct261"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct261"/></td>
        </tr>
        
		<tr>
            <td>2. Đầu tư vào công ty liên doanh, liên kết</td>
            <td class="align-c">262</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct262"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct262"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct262"/></td>
        </tr>
		<tr>
            <td>3. Đầu tư góp vốn vào đơn vị khác</td>
            <td class="align-c">263</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct263"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct263"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct263"/></td>
        </tr>
		<tr>
            <td>4. Dự phòng tổn thất đầu tư vào đơn vị khác dài hạn (*)</td>
            <td class="align-c">264</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct264"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct264"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct264"/></td>
        </tr>
		<tr>
            <td>5. Đầu tư nắm giữ đến ngày đáo hạn dài hạn</td>
            <td class="align-c">265</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct265"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct265"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct265"/></td>
        </tr>
        <tr>
            <td>6. Dự phòng đầu tư nắm giữ đến ngày đáo hạn dài hạn (*)</td>
            <td class="align-c">266</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct266"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct266"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct266"/></td>
        </tr>
        <tr>
            <td><b>VII. Tài sản dài hạn khác</b></td>
            <td class="align-c"><b>270</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct270"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct270"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct270"/></b></td>
        </tr>
		
		<tr>
            <td>1. Chi phí chờ phân bổ dài hạn</td>
            <td class="align-c">271</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct271"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct271"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct271"/></td>
        </tr>
        <tr>
            <td>2. Tài sản thuế thu nhập hoãn lại</td>
            <td class="align-c">272</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct272"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct272"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct272"/></td>
        </tr>
        <tr>
            <td>3. Thiết bị, vật tư, phụ tùng thay thế dài hạn</td>
            <td class="align-c">273</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct273"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct273"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct273"/></td>
        </tr>
       <tr>
            <td>4. Tài sản dài hạn khác</td>
            <td class="align-c">274</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct274"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct274"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct274"/></td>
        </tr>
        <tr>
            <td><b>TỔNG CỘNG TÀI SẢN (280 = 100 + 200)</b></td>
            <td class="align-c"><b>280</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct280"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct280"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct280"/></b></td>
        </tr>
       
        <tr>
            <td><b>C - NỢ PHẢI TRẢ</b></td>
            <td class="align-c"><b>300</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct300"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct300"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct300"/></b></td>
        </tr>
        <tr>
            <td><b>I. Nợ ngắn hạn</b></td>
            <td class="align-c"><b>310</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct310"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct310"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct310"/></b></td>
        </tr>
        <tr>
            <td>1. Phải trả người bán ngắn hạn</td>
            <td class="align-c">311</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct311"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct311"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct311"/></td>
        </tr>
        <tr>
            <td>2. Người mua trả tiền trước ngắn hạn</td>
            <td class="align-c">312</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct312"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct312"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct312"/></td>
        </tr>
        <tr>
            <td>3. Phải trả cổ tức, lợi nhuận</td>
            <td class="align-c">313</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct313"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct313"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct313"/></td>
        </tr>
		<tr>
            <td>4. Thuế và các khoản phải nộp Nhà nước ngắn hạn</td>
            <td class="align-c">314</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct314"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct314"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct314"/></td>
        </tr>
		<tr>
            <td>5. Phải trả người lao động</td>
            <td class="align-c">315</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct315"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct315"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct315"/></td>
        </tr>
        <tr>
            <td>6. Chi phí phải trả ngắn hạn</td>
            <td class="align-c">316</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct316"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct316"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct316"/></td>
        </tr>
        
        <tr>
            <td>7. Phải trả nội bộ ngắn hạn</td>
            <td class="align-c">317</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct317"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct317"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct317"/></td>
        </tr>
        <tr>
            <td>8. Phải trả theo tiến độ hợp đồng xây dựng ngắn hạn</td>
            <td class="align-c">318</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct318"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct318"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct318"/></td>
        </tr>
        <tr>
            <td>9. Doanh thu chờ phân bổ ngắn hạn</td>
            <td class="align-c">319</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct319"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct319"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct319"/></td>
        </tr>
        
       <tr>
            <td>10. Phải trả ngắn hạn khác</td>
            <td class="align-c">320</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct320"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct320"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct320"/></td>
        </tr>
        <tr>
            <td>11. Vay và nợ thuê tài chính ngắn hạn</td>
            <td class="align-c">321</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct321"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct321"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct321"/></td>
        </tr>
		<tr>
            <td>12. Dự phòng phải trả ngắn hạn</td>
            <td class="align-c">322</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct322"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct322"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct322"/></td>
        </tr>
		<tr>
            <td>13. Quỹ khen thưởng, phúc lợi</td>
            <td class="align-c">323</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct323"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct323"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct323"/></td>
        </tr>
		<tr>
            <td>14. Quỹ bình ổn giá</td>
            <td class="align-c">324</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct324"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct324"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct324"/></td>
        </tr>
		<tr>
            <td>15. Giao dịch mua bán lại trái phiếu Chính phủ</td>
            <td class="align-c">325</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct325"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct325"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct325"/></td>
        </tr>
		<tr>
            <td><b>II. Nợ dài hạn</b></td>
            <td class="align-c"><b>330</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct330"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct330"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct330"/></b></td>
        </tr>
		<tr>
            <td>1. Phải trả người bán dài hạn</td>
            <td class="align-c">331</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct331"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct331"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct331"/></td>
        </tr>
		<tr>
            <td>2. Người mua trả tiền trước dài hạn</td>
            <td class="align-c">332</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct332"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct332"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct332"/></td>
        </tr>
		<tr>
            <td>3. Thuế và các khoản phải nộp Nhà nước dài hạn</td>
            <td class="align-c">333</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct333"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct333"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct333"/></td>
        </tr>
		<tr>
            <td>4. Chi phí phải trả dài hạn</td>
            <td class="align-c">334</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct334"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct334"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct334"/></td>
        </tr>
		<tr>
            <td>5. Phải trả nội bộ về vốn kinh doanh</td>
            <td class="align-c">335</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct335"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct335"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct335"/></td>
        </tr>
		<tr>
            <td>6. Phải trả nội bộ dài hạn</td>
            <td class="align-c">336</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct336"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct336"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct336"/></td>
        </tr>
		<tr>
            <td>7. Doanh thu chờ phân bổ dài hạn</td>
            <td class="align-c">337</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct337"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct337"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct337"/></td>
        </tr>
		<tr>
            <td>8. Phải trả dài hạn khác</td>
            <td class="align-c">338</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct338"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct338"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct338"/></td>
        </tr>
		<tr>
            <td>9. Vay và nợ thuê tài chính dài hạn</td>
            <td class="align-c">339</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct339"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct339"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct339"/></td>
        </tr>
		<tr>
            <td>10. Trái phiếu chuyển đổi</td>
            <td class="align-c">340</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct340"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct340"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct340"/></td>
        </tr>
		<tr>
            <td>11. Cổ phiếu ưu đãi</td>
            <td class="align-c">341</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct341"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct341"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct341"/></td>
        </tr>
		<tr>
            <td>12. Thuế thu nhập hoãn lại phải trả</td>
            <td class="align-c">342</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct342"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct342"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct342"/></td>
        </tr>
		<tr>
            <td>13. Dự phòng phải trả dài hạn</td>
            <td class="align-c">343</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct343"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct343"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct343"/></td>
        </tr>
		<tr>
            <td>14. Quỹ phát triển khoa học và công nghệ</td>
            <td class="align-c">344</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct344"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct344"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct344"/></td>
        </tr>
		<tr>
            <td><b>D - VỐN CHỦ SỞ HỮU</b></td>
            <td class="align-c"><b>400</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct400"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct400"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct400"/></b></td>
        </tr>
		<tr>
            <td>1. Vốn góp của chủ sở hữu</td>
            <td class="align-c">411</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct411"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct411"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct411"/></td>
        </tr>
		<tr>
            <td>- Cổ phiếu phổ thông có quyền biểu quyết</td>
            <td class="align-c">411a</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct411a"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct411a"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct411a"/></td>
        </tr>
		<tr>
            <td>- Cổ phiếu ưu đãi</td>
            <td class="align-c">411b</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct411b"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct411b"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct411b"/></td>
        </tr>
		<tr>
            <td>2. Thặng dư vốn</td>
            <td class="align-c">412</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct412"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct412"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct412"/></td>
        </tr>
		<tr>
            <td>3. Quyền chọn chuyển đổi trái phiếu</td>
            <td class="align-c">413</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct413"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct413"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct413"/></td>
        </tr>
		<tr>
            <td>4. Vốn khác của chủ sở hữu</td>
            <td class="align-c">414</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct414"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct414"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct414"/></td>
        </tr>
		<tr>
            <td>5. Cổ phiếu mua lại của chính mình (*)</td>
            <td class="align-c">415</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct415"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct415"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct415"/></td>
        </tr>
		<tr>
            <td>6. Chênh lệch đánh giá lại tài sản</td>
            <td class="align-c">416</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct416"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct416"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct416"/></td>
        </tr>
		<tr>
            <td>7. Chênh lệch tỷ giá hối đoái</td>
            <td class="align-c">417</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct417"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct417"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct417"/></td>
        </tr>
		<tr>
            <td>8. Quỹ đầu tư phát triển</td>
            <td class="align-c">418</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct418"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct418"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct418"/></td>
        </tr>
		<tr>
            <td>9. Quỹ khác thuộc vốn chủ sở hữu</td>
            <td class="align-c">419</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct419"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct419"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct419"/></td>
        </tr>
		<tr>
            <td>10. Lợi nhuận sau thuế chưa phân phối</td>
            <td class="align-c">420</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct420"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct420"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct420"/></td>
        </tr>
		<tr>
            <td>- LNST chưa phân phối lũy kế đến cuối kỳ trước</td>
            <td class="align-c">420a</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct420a"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct420a"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct420a"/></td>
        </tr>
		<tr>
            <td>- LNST chưa phân phối kỳ này</td>
            <td class="align-c">420b</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct420b"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct420b"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct420b"/></td>
        </tr>
		<tr>
            <td><b>TỔNG CỘNG NGUỒN VỐN (440 = 300 + 440)</b></td>
            <td class="align-c"><b>440</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/ThuyetMinh/ct440"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoCuoiNam/ct440"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongLienTuc/SoDauNam/ct440"/></b></td>
        </tr>
           
 </table>
 </div>	
 </div>
    <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC99">   
</xsl:call-template>

<div id="sigDiv"/>
</td>
</tr>
</table>
</xsl:if>
<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongKhongLienTuc = 'true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoatDongKhongLienTuc = '1'">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 99/2025/TT-BTC ngày 27 tháng 10 năm 2025 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader-BCTC99_KLT_Nam">
		<xsl:with-param name="mauTKhai" select="'Mẫu số B01 - DNKLT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
 

 
<!-- BÁO CÁO TÀI CHÍNH Áp dụng cho doanh nghiệp không đáp ứng giả định hoạt động liên tục --> 
 
<div class="ndungtkhai_div">
<div class="content">

<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
            <td class="align-c"><b>TÀI SẢN</b></td>
            <td class="align-c"><b>Mã số</b></td>
            <td class="align-c"><b>Thuyết minh</b></td>
            <td class="align-c"><b>Số cuối năm</b></td>
            <td class="align-c"><b>Số đầu năm</b></td>
        </tr>
        <tr>
            <td class="align-c"><b>1</b></td>
            <td class="align-c"><b>2 </b></td>
            <td class="align-c"><b>3 </b></td>
            <td class="align-c"><b>4 </b></td>
            <td class="align-c"><b>5 </b></td>
        </tr>
      
        
<!-- A - TÀI SẢN -->
        
        <tr>
            <td><b>A - TÀI SẢN</b></td>
            <td class="align-c"><b>100</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct100"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct100"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct100"/></b></td>
        </tr>
        <tr>
            <td><b>I. Tiền và các khoản tương đương tiền</b></td>
            <td class="align-c"><b>110</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct110"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct110"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct110"/></b></td>
        </tr>
        <tr>
            <td>1. Tiền</td>
            <td class="align-c">111</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct111"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct111"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct111"/></td>
        </tr>
        <tr>
            <td>2. Các khoản tương đương tiền</td>
            <td class="align-c">112</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct112"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct112"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct112"/></td>
        </tr>
        <tr>
            <td><b>II. Đầu tư tài chính</b></td>
            <td class="align-c"><b>120</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct120"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct120"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct120"/></b></td>
        </tr>
        <tr>
            <td>1. Chứng khoán kinh doanh</td>
            <td class="align-c">121</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct121"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct121"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct121"/></td>
        </tr>
        <tr>
            <td>2. Đầu tư nắm giữ đến ngày đáo hạn</td>
            <td class="align-c">122</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct122"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct122"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct122"/></td>
        </tr>
        <tr>
            <td>3. Đầu tư vào công ty con</td>
            <td class="align-c">123</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct123"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct123"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct123"/></td>
        </tr>
		<tr>
            <td>4. Đầu tư vào công ty liên doanh, liên kết</td>
            <td class="align-c">124</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct124"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct124"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct124"/></td>
        </tr>
		<tr>
            <td>5. Đầu tư góp vốn vào đơn vị khác</td>
            <td class="align-c">125</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct125"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct125"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct125"/></td>
        </tr>
		
        
		<tr>
            <td><b>III. Các khoản phải thu</b></td>
            <td class="align-c"><b>130</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct130"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct130"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct130"/></b></td>
        </tr>
		<tr>
            <td>1. Phải thu của khách hàng</td>
            <td class="align-c">131</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct131"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct131"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct131"/></td>
        </tr>
		<tr>
            <td>2. Trả trước cho người bán</td>
            <td class="align-c">132</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct132"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct132"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct132"/></td>
        </tr>
		<tr>
            <td>3. Vốn kinh doanh ở đơn vị trực thuộc</td>
            <td class="align-c">133</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct133"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct133"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct133"/></td>
        </tr>
		<tr>
            <td>4. Phải thu nội bộ</td>
            <td class="align-c">134</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct134"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct134"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct134"/></td>
        </tr>
		<tr>
            <td>5. Phải thu theo tiến độ hợp đồng xây dựng</td>
            <td class="align-c">135</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct135"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct135"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct135"/></td>
        </tr>
		<tr>
            <td>6. Phải thu khác</td>
            <td class="align-c">136</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct136"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct136"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct136"/></td>
        </tr>
		<tr>
            <td>7. Tài sản thiếu chờ xử lý</td>
            <td class="align-c">137</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct137"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct137"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct137"/></td>
        </tr>
		<tr>
            <td><b>IV. Hàng tồn kho</b></td>
            <td class="align-c"><b>140</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct140"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct140"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct140"/></b></td>
        </tr>
        
		
        <tr>
            <td><b>V. Tài sản cố định</b></td>
            <td class="align-c"><b>150</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct150"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct150"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct150"/></b></td>
        </tr>
		<tr>
            <td>1. Tài sản cố định hữu hình</td>
            <td class="align-c">151</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct151"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct151"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct151"/></td>
        </tr>
        <tr>
            <td>2. Tài sản cố định thuê tài chính</td>
            <td class="align-c">152</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct152"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct152"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct152"/></td>
        </tr>
        <tr>
            <td>3. Tài sản cố định vô hình</td>
            <td class="align-c">153</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct153"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct153"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct153"/></td>
        </tr>
       <tr>
            <td><b>VI. Tài sản sinh học</b></td>
            <td class="align-c"><b>160</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct160"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct160"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct160"/></b></td>
        </tr>
        <tr>
            <td>1. Súc vật nuôi cho sản phẩm định kỳ</td>
            <td class="align-c">161</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct161"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct161"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct161"/></td>
        </tr>
          <tr>
            <td>2. Súc vật nuôi lấy sản phẩm một lần</td>
            <td class="align-c">162</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct162"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct162"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct162"/></td>
        </tr>   
        <tr>
            <td>3. Cây trồng theo mùa vụ hoặc lấy sản phẩm một lần</td>
            <td class="align-c">163</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct163"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct163"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct163"/></td>
        </tr>
		
		
        <tr>
            <td><b>VI. Bất động sản đầu tư</b></td>
            <td class="align-c"><b>170</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct170"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct170"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct170"/></b></td>
        </tr>
		<tr>
            <td><b>VII. Chi phí xây dựng cơ bản dở dang</b></td>
            <td class="align-c"><b>180</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct180"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct180"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct180"/></b></td>
        </tr>
		<tr>
            <td><b>VIII. Tài sản khác</b></td>
            <td class="align-c"><b>190</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct190"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct190"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct190"/></b></td>
        </tr>
		<tr>
            <td>1. Chi phí chờ phân bổ</td>
            <td class="align-c">191</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct191"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct191"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct191"/></td>
        </tr>
		
		<tr>
            <td>2. Thuế GTGT được khấu trừ</td>
            <td class="align-c">192</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct192"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct192"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct192"/></td>
        </tr>
		<tr>
            <td>3. Thuế và các khoản khác phải thu Nhà nước</td>
            <td class="align-c">193</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct193"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct193"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct193"/></td>
        </tr>
		<tr>
            <td>4. Giao dịch mua bán lại trái phiếu Chính phủ</td>
            <td class="align-c">194</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct194"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct194"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct194"/></td>
        </tr>
		
		<tr>
            <td>5. Tài sản thuế thu nhập hoãn lại</td>
            <td class="align-c">195</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct195"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct195"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct195"/></td>
        </tr>
		<tr>
            <td>6. Tài sản khác</td>
            <td class="align-c">196</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct196"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct196"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct196"/></td>
        </tr>
		
       
        <tr>
            <td><b>B - NỢ PHẢI TRẢ</b></td>
            <td class="align-c"><b>300</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct300"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct300"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct300"/></b></td>
        </tr>
        
        <tr>
            <td>1. Phải trả người bán</td>
            <td class="align-c">311</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct311"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct311"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct311"/></td>
        </tr>
        <tr>
            <td>2. Người mua trả tiền trước</td>
            <td class="align-c">312</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct312"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct312"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct312"/></td>
        </tr>
        <tr>
            <td>3. Phải trả về cổ tức, lợi nhuận</td>
            <td class="align-c">313</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct313"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct313"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct313"/></td>
        </tr>
		<tr>
            <td>4. Thuế và các khoản phải nộp Nhà nước</td>
            <td class="align-c">314</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct314"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct314"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct314"/></td>
        </tr>
		<tr>
            <td>5. Phải trả người lao động</td>
            <td class="align-c">315</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct315"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct315"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct315"/></td>
        </tr>
        <tr>
            <td>6. Chi phí phải trả</td>
            <td class="align-c">316</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct316"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct316"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct316"/></td>
        </tr>
        
        <tr>
            <td>7. Phải trả nội bộ về vốn kinh doanh</td>
            <td class="align-c">317</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct317"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct317"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct317"/></td>
        </tr>
        <tr>
            <td>8. Phải trả nội bộ khác</td>
            <td class="align-c">318</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct318"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct318"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct318"/></td>
        </tr>
        <tr>
            <td>9. Phải trả theo tiến độ hợp đồng xây dựng</td>
            <td class="align-c">319</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct319"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct319"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct319"/></td>
        </tr>
        
       <tr>
            <td>10. Doanh thu chờ phân bổ</td>
            <td class="align-c">320</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct320"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct320"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct320"/></td>
        </tr>
        <tr>
            <td>11. Phải trả khác</td>
            <td class="align-c">321</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct321"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct321"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct321"/></td>
        </tr>
		<tr>
            <td>12. Vay và nợ thuê tài chính</td>
            <td class="align-c">322</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct322"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct322"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct322"/></td>
        </tr>
		<tr>
            <td>13. Trái phiếu chuyển đổi</td>
            <td class="align-c">323</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct323"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct323"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct323"/></td>
        </tr>
		<tr>
            <td>14. Cổ phiếu ưu đãi</td>
            <td class="align-c">324</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct324"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct324"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct324"/></td>
        </tr>
		<tr>
            <td>15. Thuế thu nhập hoãn lại phải trả</td>
            <td class="align-c">325</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct325"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct325"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct325"/></td>
        </tr>
		<tr>
            <td>16. Dự phòng phải trả</td>
            <td class="align-c">326</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct326"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct326"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct326"/></td>
        </tr>
		<tr>
            <td>17. Quỹ khen thưởng, phúc lợi</td>
            <td class="align-c">327</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct327"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct327"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct327"/></td>
        </tr>
		
		<tr>
            <td>18. Quỹ phát triển khoa học và công nghệ</td>
            <td class="align-c">328</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct328"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct328"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct328"/></td>
        </tr>
		<tr>
            <td>19. Quỹ bình ổn giá</td>
            <td class="align-c">329</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct329"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct329"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct329"/></td>
        </tr>
		<tr>
            <td>20. Giao dịch mua bán lại trái phiếu Chính phủ</td>
            <td class="align-c">330</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct330"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct330"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct330"/></td>
        </tr>
		
		<tr>
            <td><b>C - VỐN CHỦ SỞ HỮU</b></td>
            <td class="align-c"><b>400</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct400"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct400"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct400"/></b></td>
        </tr>
		<tr>
            <td>1. Vốn góp của chủ sở hữu</td>
            <td class="align-c">411</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct411"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct411"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct411"/></td>
        </tr>
		<tr>
            <td>- Cổ phiếu phổ thông có quyền biểu quyết</td>
            <td class="align-c">411a</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct411a"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct411a"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct411a"/></td>
        </tr>
		<tr>
            <td>- Cổ phiếu ưu đãi</td>
            <td class="align-c">411b</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct411b"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct411b"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct411b"/></td>
        </tr>
		<tr>
            <td>2. Thặng dư vốn</td>
            <td class="align-c">412</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct412"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct412"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct412"/></td>
        </tr>
		<tr>
            <td>3. Quyền chọn chuyển đổi trái phiếu</td>
            <td class="align-c">413</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct413"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct413"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct413"/></td>
        </tr>
		<tr>
            <td>4. Vốn khác của chủ sở hữu</td>
            <td class="align-c">414</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct414"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct414"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct414"/></td>
        </tr>
		<tr>
            <td>5. Cổ phiếu mua lại của chính mình (*)</td>
            <td class="align-c">415</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct415"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct415"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct415"/></td>
        </tr>
		<tr>
            <td>6. Quỹ đầu tư phát triển</td>
            <td class="align-c">416</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct416"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct416"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct416"/></td>
        </tr>
		<tr>
            <td>7. Quỹ khác thuộc vốn chủ sở hữu</td>
            <td class="align-c">417</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct417"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct417"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct417"/></td>
        </tr>
		<tr>
            <td>8. Lợi nhuận sau thuế chưa phân phối</td>
            <td class="align-c">418</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct418"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct418"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct418"/></td>
        </tr>
		<tr>
            <td>- LNST chưa phân phối lũy kế đến cuối kỳ trước</td>
            <td class="align-c">418a</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct418a"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct418a"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct418a"/></td>
        </tr>
		<tr>
            <td>- LNST chưa phân phối kỳ này</td>
            <td class="align-c">418b</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct418b"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct418b"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct418b"/></td>
        </tr>
		
		<tr>
            <td><b>TỔNG CỘNG NGUỒN VỐN (440 = 300 + 440)</b></td>
            <td class="align-c"><b>440</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/ThuyetMinh/ct440"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoCuoiNam/ct440"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/BCTHTC_HoatDongKhongLienTuc/SoDauNam/ct440"/></b></td>
        </tr>
           
 </table>
 </div>	
 </div>
    <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC99">   
</xsl:call-template>

<div id="sigDiv"/>
</td>
</tr>
</table>
</xsl:if>
	</xsl:template>		
	
</xsl:stylesheet>