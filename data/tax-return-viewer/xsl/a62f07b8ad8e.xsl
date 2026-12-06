<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC71_BCDTK">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL1"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				
				
				<table class="ttinnnt_table">
				<tr>
					<td class="align-c" rowSpan="2">
					<p>Đơn vị báo cáo: <xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></p>
					<p>Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>,<xsl:value-of select="$ttkthue/NNT/phuongXa"/>, <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></p>
					
					</td>
					<tr>
			<td style="width:50%;text-align:center">
				<b>Mẫu số F01 - HTX</b>

<br/><i>(Kèm theo Thông tư số 71/2024/TT-BTC ngày 07 tháng 10 năm 2024 của Bộ trưởng Bộ Tài chính)</i>
				
            </td>
		
		</tr>
					
				</tr>
				
				<tr>
				<td class="align-c" colspan="2">
					<br/>		
		<b>
						BẢNG CÂN ĐỐI TÀI KHOẢN
						 </b>
						
						 
						
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					
					Năm <xsl:value-of select="ihtkk:stringDatetime($denNgay,'yyyy')"/>
					</td>
				</tr>
				
				
			</table>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC71-BCDTK">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
		<table width="100%">
            <td class="align-c" width="33%">								
                                    <b>NGƯỜI LẬP BIỂU</b><br/>(Ký, họ tên) 
							
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/nguoiLapBieu"/>
									<br/>
			</td>       
			<td class="align-c" width="33%">								
                                    <b>KẾ TOÁN TRƯỞNG</b><br/>(Ký, họ tên) 
									
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/keToanTruong"/>
									<br/>
			</td>       
            <td class="align-c" width="33%">								
                                    <i>Lập, ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'yyyy')"/></i><br/>
									<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT </b><br/><i>(Ký, họ tên, đóng dấu) </i>
								
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/giamDoc"/>
									<br/>
									</td>
	    </table>
		<br/>
			<div><b>Ghi chú:</b><i> Đối với trường hợp thuê dịch vụ làm kế toán, làm kế toán trưởng thì phải ghi rõ số Giấy chứng nhận đăng ký hành nghề dịch vụ kế toán, tên đơn vị cung cấp dịch vụ kế toán.</i></div>								
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
			<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 71/2024/TT-BTC ngày 07 tháng 10 năm 2024 của Bộ trưởng Bộ Tài chín'"/>
		<xsl:variable name="ghiChuPL2" select="''"/>
			<xsl:call-template name="tkhaiHeader-plucBCTC71_BCDTK">
		<xsl:with-param name="mauTKhai" select="'F01 - HTX'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG CÂN ĐỐI TÀI KHOẢN'"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL2"/>
	 </xsl:call-template>

<!-- LƯU CHUYỂN TIỀN TỆ TRỰC TIẾP  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_BCDTK">	
	<xsl:variable name="pluc04" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_BCDTK"/>	
	

	 
	<div class="ndungtkhai_div">
	<div class="content">
	
<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
            <td class="align-c" rowspan="2"><b>Số hiệu tài khoản </b></td>
            <!-- <td class="align-c" rowspan="3"><b>Thuyết minh </b></td> -->
			<td class="align-c" rowspan="2"><b>Tên tài khoản </b></td>
            <td class="align-c" colspan="2"><b>Số dư đầu kỳ</b></td>
           <td class="align-c" colspan="2"><b>Số phát sinh trong kỳ</b></td>
           <td class="align-c" colspan="2"><b>Số dư cuối kỳ</b></td>
        </tr>
		
		<!-- <tr>
			<td class="align-c" rowspan="2"><b>Số tăng</b></td>
			<td class="align-c" rowspan="2"><b>số giảm</b></td>
			
		 </tr> -->
        <!-- <tr> -->
            <!-- <td class="align-c" rowspan="2"><b><xsl:value-of select="ihtkk:kyTinhThueTruMot($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></td> -->
            <!-- <td class="align-c" rowspan="2"><b><xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></td> -->
            <!-- <td class="align-c" colspan="2"><b><xsl:value-of select="ihtkk:kyTinhThueTruMot($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></td> -->
            <!-- <td class="align-c" colspan="2"><b><xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></td> -->
            <!-- <td class="align-c"  rowspan="2"><b><xsl:value-of select="ihtkk:kyTinhThueTruMot($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></td> -->
             <!-- <td class="align-c"  rowspan="2"><b><xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></td> -->
        <!-- </tr>   -->
        <tr>
			

			<td class="align-c"><b>Nợ</b></td>
			<td class="align-c"><b>Có</b></td>
			<td class="align-c"><b>Nợ</b></td>
			<td class="align-c"><b>Có</b></td>
            <td class="align-c"><b>Nợ</b></td>
			<td class="align-c"><b>Có</b></td>
		  </tr>      
        
        <tr>
            <td class="align-c"><b>A</b></td>
			 <td class="align-c"><b>B</b></td>
            <td class="align-c"><b>1</b></td>
            <td class="align-c"><b>2</b></td>
            <td class="align-c"><b>3</b></td>
            <td class="align-c"><b>4</b></td>
			<td class="align-c"><b>5</b></td>
            <td class="align-c"><b>6</b></td>
        </tr>
		<tr>
		   <td><b>111</b></td>
		    <td><b>Tiền mặt</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct111"/></td>
        </tr>
<tr>
		     <td>1111</td>
            <td>Tiền Việt Nam</td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1111"/></td>
        </tr>   
        <tr>
            <td>1112</td>		
            <td>Tiền ngoại tệ</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1112"/></td>
        </tr> 
		<tr>
		   <td><b>112</b></td>
		    <td><b>Tiền gửi Ngân hàng</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct112"/></td>
        </tr>
		<tr>
		   <td>1121</td>
		    <td>Tiền Việt Nam</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1121"/></td>
        </tr>
		<tr>
		   <td>1122</td>
		    <td>Ngoại tệ</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1122"/></td>
        </tr>
<tr>
            <td><b>121</b></td>		
            <td><b>Đầu tư tài chính</b></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct121"/></td>
        </tr>
<tr>
            <td>1211</td>		
            <td>Tiền gửi có kỳ hạn</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1211"/></td>
        </tr>
<tr>
            <td>1218</td>		
            <td>Đầu tư tài chính khác</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1218"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1218"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1218"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1218"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1218"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1218"/></td>
        </tr>		
        <tr>  
		    <td><b>131</b></td>	
            <td><b>Phải thu của khách hàng</b></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct131"/></td>
        </tr>    
		<tr>  
		    <td><b>132</b></td>	
            <td><b>Phải thu của hoạt động cho vay nội bộ</b></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct131"/></td>
        </tr> 		
        
         <tr>  
            <td>1321</td>	
            <td>Phải thu hoạt động cho vay nội bộ</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1321"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1321"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1321"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1321"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1321"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1321"/></td>
        </tr> 
		<tr>  
            <td>13211</td>	
            <td>Phải thu về gốc cho vay nội bộ</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct13211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct13211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct13211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct13211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct13211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct13211"/></td>
        </tr> 
		<tr>  
            <td>13212</td>	
            <td>Phải thu về lãi cho vay nội bộ</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct13212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct13212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct13212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct13212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct13212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct13212"/></td>
        </tr> 
		<tr>  
            <td>1322</td>	
            <td>Phải thu hoạt động cho vay nội bộ khác</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1322"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1322"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1322"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1322"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1322"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1322"/></td>
        </tr> 	
			<tr>  
            <td><b>133</b></td>	
            <td><b>Thuế GTGT được khấu trừ</b></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct133"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct133"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct133"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct133"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct133"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct133"/></td>
        </tr> 
		
		<tr> 
             <td>1331</td>	
             <td>Thuế GTGT được khấu trừ của hàng hóa, dịch vụ</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1331"/></td>
        </tr>          
		<tr> 
            <td>1332</td>	
            <td>Thuế GTGT được khấu trừ của TSCĐ</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1332"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1332"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1332"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1332"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1332"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1332"/></td>
        </tr>  
		<tr> 
            <td><b>136</b></td>	
            <td><b>Phải thu giữa các đơn vị nội bộ trong HTX</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct136"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct136"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct136"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct136"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct136"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct136"/></td>
        </tr>
		<tr> 
            <td>1361</td>	
            <td>Vốn kinh doanh ở đơn vị trực thuộc</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1361"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1361"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1361"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1361"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1361"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1361"/></td>
        </tr>
		<tr> 
            <td>1368</td>	
            <td>Phải thu khác giữa các đơn vị nội bộ</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1368"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1368"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1368"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1368"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1368"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1368"/></td>
        </tr>
		<tr> 
            <td><b>138</b></td>	
            <td><b>Phải thu khác</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct138"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct138"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct138"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct138"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct138"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct138"/></td>
        </tr>
		<tr> 
            <td><b>141</b></td>	
            <td><b>Tạm ứng</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct141"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct141"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct141"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct141"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct141"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct141"/></td>
        </tr>
		<tr> 
            <td><b>151</b></td>	
            <td><b>Hàng mua đang đi đường</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct151"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct151"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct151"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct151"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct151"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct151"/></td>
        </tr>
		
		<tr> 
            <td><b>152</b></td>	
            <td><b>Vật liệu, dụng cụ</b></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct152"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct152"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct152"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct152"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct152"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct152"/></td>
        </tr>  
		<tr> 
            <td><b>154</b></td>	
            <td><b>Chi phí sản xuất, kinh doanh dở dang</b></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct154"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct154"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct154"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct154"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct154"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct154"/></td>
        </tr>
		<tr> 
            <td><b>156</b></td>	
            <td><b>Thành phẩm, hàng hóa</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct156"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct156"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct156"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct156"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct156"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct156"/></td>
        </tr>
		<tr> 
            <td><b>157</b></td>	
            <td><b>Hàng gửi đi bán</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct157"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct157"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct157"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct157"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct157"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct157"/></td>
        </tr>
		<tr> 
            <td><b>211</b></td>	
            <td><b>Tài sản cố định</b></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct211"/></td>
        </tr>
		<tr> 
            <td>2111</td>	
            <td>TSCĐ hữu hình</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct2111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct2111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct2111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct2111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct2111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct2111"/></td>
        </tr>
		<tr> 
            <td>2113</td>	
            <td>TSCĐ vô hình</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct2113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct2113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct2113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct2113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct2113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct2113"/></td>
        </tr>
		<tr> 
            <td>2114</td>	
            <td>TSCĐ thuê tài chính</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct2114"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct2114"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct2114"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct2114"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct2114"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct2114"/></td>
        </tr>
		<tr> 
            <td>2117</td>	
            <td>Bất động sản đầu tư</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct2117"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct2117"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct2117"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct2117"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct2117"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct2117"/></td>
        </tr>
		<tr> 
            <td><b>212</b></td>	
            <td><b>Tài sản chung không chia</b></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct212"/></td>
        </tr>
		<tr> 
            <td><b>214</b></td>	
            <td><b>Hao mòn tài sản cố định</b></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct214"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct214"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct214"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct214"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct214"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct214"/></td>
        </tr>
		<tr> 
            <td>2141</td>	
            <td>Hao mòn TSCĐ hữu hình</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct2141"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct2141"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct2141"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct2141"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct2141"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct2141"/></td>
        </tr>
		<tr> 
            <td>2142</td>	
            <td>Hao mòn tài sản chung không chia</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct2142"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct2142"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct2142"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct2142"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct2142"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct2142"/></td>
        </tr>
		<tr> 
            <td>2143</td>	
            <td>Hao mòn TSCĐ vô hình</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct2143"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct2143"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct2143"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct2143"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct2143"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct2143"/></td>
        </tr>
		<tr> 
            <td>2144</td>	
            <td>Hao mòn TSCĐ thuê tài chính</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct2144"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct2144"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct2144"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct2144"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct2144"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct2144"/></td>
        </tr>
		<tr> 
            <td>2147</td>	
            <td>Hao mòn bất động sản đầu tư</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct2147"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct2147"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct2147"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct2147"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct2147"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct2147"/></td>
        </tr>
		<tr> 
            <td><b>229</b></td>	
            <td><b>Dự phòng tổn thất tài sản</b></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct229"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct229"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct229"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct229"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct229"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct229"/></td>
        </tr>
		<tr> 
            <td><b>242</b></td>	
            <td><b>Tài sản khác</b></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct242"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct242"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct242"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct242"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct242"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct242"/></td>
        </tr>
		<tr> 
            <td>2421</td>	
            <td>Chi phí chờ phân bổ</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct2421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct2421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct2421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct2421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct2421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct2421"/></td>
        </tr>
		<tr> 
            <td>2422</td>	
            <td>Xây dựng cơ bản dở dang</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct2422"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct2422"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct2422"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct2422"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct2422"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct2422"/></td>
        </tr>
		 <tr>
		 <td/>
           <td><b>LOẠI TÀI KHOẢN NỢ PHẢI TRẢ</b></td>
		   <td/>
		   <td/>
		   <td/>
		 <td/>
		   <td/>
		   <td/>
        </tr>
          <tr>
		    <td><b>331</b></td>
            <td><b>Phải trả cho người bán</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct331"/></td>
        </tr>
		<tr>
		    <td><b>332</b></td>
            <td><b>Phải trả của hoạt động tín dụng nội bộ</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct332"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct332"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct332"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct332"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct332"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct332"/></td>
        </tr>
		 <tr>
		    <td>3321</td>
            <td>Phải trả từ hoạt động đi vay của thành viên</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3321"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3321"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3321"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3321"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3321"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3321"/></td>
        </tr>
		<tr>
		    <td>33211</td>
            <td>Phải trả về gốc vay</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct33211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct33211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct33211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct33211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct33211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct33211"/></td>
        </tr>
		<tr>
		    <td>33212</td>
            <td>Phải trả về lãi vay</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct33212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct33212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct33212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct33212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct33212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct33212"/></td>
        </tr>
		<tr>
		    <td>3322</td>
            <td>Phải trả hoạt động tín dụng nội bộ khác</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3322"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3322"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3322"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3322"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3322"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3322"/></td>
        </tr>
		<tr>
		    <td><b>333</b></td>
            <td><b>Thuế và các khoản phải nộp nhà nước</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct333"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct333"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct333"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct333"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct333"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct333"/></td>
        </tr>
		<tr>
		    <td>3331</td>
            <td>Thuế giá trị gia tăng phải nộp</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3331"/></td>
        </tr>
		<tr>
		    <td>3334</td>
            <td>Thuế thu nhập doanh nghiệp</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3334"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3334"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3334"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3334"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3334"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3334"/></td>
        </tr>
		<tr>
		    <td>3338</td>
            <td>Thuế khác, phí, lệ phí và các khoản khác phải nộp Nhà nước</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3338"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3338"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3338"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3338"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3338"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3338"/></td>
        </tr>
		<tr>
		    <td><b>334</b></td>
            <td><b>Phải trả người lao động</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct334"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct334"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct334"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct334"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct334"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct334"/></td>
        </tr>
		<tr>
		    <td><b>335</b></td>
            <td><b>Các khoản phải nộp theo lương</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct335"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct335"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct335"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct335"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct335"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct335"/></td>
        </tr>
		<tr>
		    <td><b>336</b></td>
            <td><b>Phải trả giữa các đơn vị nội bộ trong HTX</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct336"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct336"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct336"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct336"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct336"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct336"/></td>
        </tr>
		<tr>
		    <td>3361</td>
            <td>Phải trả nội bộ về vốn kinh doanh</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3361"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3361"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3361"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3361"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3361"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3361"/></td>
        </tr>
		<tr>
		    <td>3368</td>
            <td>Phải trả khác giữa các đơn vị nội bộ</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3368"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3368"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3368"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3368"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3368"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3368"/></td>
        </tr>
		<tr>
		    <td><b>338</b></td>
            <td><b>Phải trả khác</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct338"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct338"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct338"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct338"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct338"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct338"/></td>
        </tr>
		<tr>
		    <td><b>341</b></td>
            <td><b>Phải trả nợ vay</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct341"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct341"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct341"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct341"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct341"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct341"/></td>
        </tr>
		<tr>
		    <td><b>342</b></td>
            <td><b>Khoản hỗ trợ của Nhà nước phải hoàn lại</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct342"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct342"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct342"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct342"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct342"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct342"/></td>
        </tr>
		<!-- <tr>
		    <td>342</td>
            <td>Khoản hỗ trợ của Nhà nước phải hoàn lại</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct342"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct342"></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct342"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct342"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct342"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct342"/></td>
        </tr> -->
		<tr>
		    <td><b>353</b></td>
            <td><b>Quỹ khen thưởng phúc lợi</b></td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct353"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct353"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct353"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct353"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct353"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct353"/></td>
        </tr>
		<tr>
		    <td>3531</td>
            <td>Quỹ khen thưởng</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3531"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3531"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3531"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3531"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3531"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3531"/></td>
        </tr>
		<tr>
		    <td>3532</td>
            <td>Quỹ phúc lợi</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3532"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3532"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3532"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3532"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3532"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3532"/></td>
        </tr>
		<tr>
		    <td>3533</td>
            <td>Quỹ phúc lợi đã hình thành TSCĐ</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3533"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3533"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3533"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3533"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3533"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3533"/></td>
        </tr>
		<tr>
		 <td/>
           <td><b>LOẠI TÀI KHOẢN VỐN CHỦ SỞ HỮU</b></td>
		   <td/>
		   <td/>
		   <td/>
		 <td/>
		   <td/>
		   <td/>
        </tr>
          <tr>
		    <td><b>411</b></td>
            <td><b>Vốn đầu tư của chủ sở hữu</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct411"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct411"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct411"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct411"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct411"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct411"/></td>
        </tr>
		<tr>
		    <td>4111</td>
            <td>Vốn góp của thành viên</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct4111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct4111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct4111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct4111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct4111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct4111"/></td>
        </tr>
		<tr>
		    <td>4118</td>
            <td>Vốn khác </td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct4118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct4118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct4118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct4118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct4118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct4118"/></td>
        </tr>
		<tr>
		    <td><b>418</b></td>
            <td><b>Các quỹ thuộc vốn chủ sở hữu</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct418"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct418"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct418"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct418"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct418"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct418"/></td>
        </tr>
		<tr>
		    <td><b>421</b></td>
            <td><b>Lợi nhuận sau thuế chưa phân phối</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct421"/></td>
        </tr>
		<tr>
		    <td>4211</td>
            <td>Lợi nhuận sau thuế chưa phân phối của giao dịch bên ngoài</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct4211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct4211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct4211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct4211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct4211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct4211"/></td>
        </tr>
		<tr>
		    <td>4212</td>
            <td>Lợi nhuận sau thuế chưa phân phối của giao dịch nội bộ</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct4212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct4212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct4212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct4212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct4212"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct4212"/></td>
        </tr>
		<tr>
		    <td><b>442</b></td>
            <td><b>Quỹ chung không chia của HTX</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct442"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct442"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct442"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct442"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct442"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct442"/></td>
        </tr>
		<tr>
		    <td>4421</td>
            <td>Quỹ chung không chia</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct4421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct4421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct4421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct4421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct4421"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct4421"/></td>
        </tr>
		<tr>
		    <td>4422</td>
            <td>Nguồn hình thành tài sản chung không chia</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct4422"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct4422"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct4422"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct4422"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct4422"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct4422"/></td>
        </tr>
		<tr>
		    <td><b>511</b></td>
            <td><b>Doanh thu từ giao dịch bên ngoài</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct511"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct511"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct511"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct511"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct511"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct511"/></td>
        </tr>
		<tr>
		    <td>5111</td>
            <td>Doanh thu bán hàng hóa</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct5111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct5111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct5111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct5111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct5111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct5111"/></td>
        </tr>
		<tr>
		    <td>5112</td>
            <td>Doanh thu bán sản phẩm</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct5112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct5112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct5112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct5112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct5112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct5112"/></td>
        </tr>
		<tr>
		    <td>5113</td>
            <td>Doanh thu cung cấp dịch vụ</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct5113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct5113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct5113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct5113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct5113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct5113"/></td>
        </tr>
		<tr>
		    <td>5118</td>
            <td>Doanh thu khác</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct5118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct5118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct5118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct5118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct5118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct5118"/></td>
        </tr>
		<tr>
		    <td><b>512</b></td>
            <td><b>Doanh thu từ giao dịch nội bộ</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct512"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct512"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct512"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct512"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct512"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct512"/></td>
        </tr>
		<tr>
		    <td>5121</td>
            <td>Doanh thu bán sản phẩm, vật tư</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct5121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct5121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct5121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct5121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct5121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct5121"/></td>
        </tr>
		<tr>
		    <td>5122</td>
            <td>Doanh thu cung cấp dịch vụ</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct5122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct5122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct5122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct5122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct5122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct5122"/></td>
        </tr>
		<tr>
		    <td>5123</td>
            <td>Doanh thu hoạt động cho vay nội bộ</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct5123"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct5123"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct5123"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct5123"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct5123"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct5123"/></td>
        </tr>
		<tr>
		    <td>5128</td>
            <td>Doanh thu khác</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct5128"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct5128"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct5128"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct5128"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct5128"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct5128"/></td>
        </tr>
		<tr>
		    <td><b>521</b></td>
            <td><b>Các khoản giảm trừ doanh thu</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct521"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct521"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct521"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct521"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct521"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct521"/></td>
        </tr>
		<tr>
		    <td><b>558</b></td>
            <td><b>Thu nhập khác</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct558"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct558"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct558"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct558"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct558"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct558"/></td>
        </tr>
		<tr>
		    <td>5112</td>
            <td>Doanh thu bán sản phẩm</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct5112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct5112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct5112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct5112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct5112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct5112"/></td>
        </tr>
		<tr>
		 <td/>
           <td><b>LOẠI TÀI KHOẢN CHI PHÍ </b></td>
		   <td/>
		   <td/>
		   <td/>
		 <td/>
		   <td/>
		   <td/>
        </tr>
          <tr>
		    <td><b>611</b></td>
            <td><b>Giá vốn hàng bán của giao dịch bên ngoài</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct611"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct611"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct611"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct611"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct611"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct611"/></td>
        </tr>
		<tr>
		    <td>6111</td>
            <td>Giá vốn hàng hóa</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct6111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct6111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct6111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct6111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct6111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct6111"/></td>
        </tr>
		<tr>
		    <td>6112</td>
            <td>Giá vốn sản phẩm</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct6112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct6112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct6112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct6112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct6112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct6112"/></td>
        </tr>
		<tr>
		    <td>6113</td>
            <td>Giá vốn cung cấp dịch vụ</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct6113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct6113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct6113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct6113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct6113"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct6113"/></td>
        </tr>
		<tr>
		    <td>6118</td>
            <td>Giá vốn khác</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct6118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct6118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct6118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct6118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct6118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct6118"/></td>
        </tr>
		<tr>
		    <td><b>612</b></td>
            <td><b>Chi phí của giao dịch nội bộ</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct612"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct612"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct612"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct612"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct612"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct612"/></td>
        </tr>
		<tr>
		    <td>6121</td>
            <td>Giá vốn sản phẩm, vật tư</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct6121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct6121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct6121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct6121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct6121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct6121"/></td>
        </tr>
		<tr>
		    <td>6122</td>
            <td>Giá vốn cung cấp dịch vụ</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct6122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct6122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct6122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct6122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct6122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct6122"/></td>
        </tr>
		<tr>
		    <td>6123</td>
            <td>Chi phí hoạt động cho vay nội bộ</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct6123"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct6123"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct6123"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct6123"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct6123"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct6123"/></td>
        </tr>
		<tr>
		    <td>6128</td>
            <td>Chi phí khác</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct6128"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct6128"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct6128"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct6128"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct6128"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct6128"/></td>
        </tr>
		<tr>
		    <td><b>642</b></td>
            <td><b>Chi phí quản lý kinh doanh </b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct642"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct642"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct642"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct642"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct642"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct642"/></td>
        </tr>
		<tr>
		    <td><b>658</b></td>
            <td><b>Chi phí khác</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct658"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct658"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct658"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct658"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct658"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct658"/></td>
        </tr>
		<tr>
		    <td><b>659</b></td>
            <td><b>Chi phí thuế thu nhập doanh nghiệp</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct659"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct659"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct659"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct659"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct659"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct659"/></td>
        </tr>
		<tr>
		 <td/>
           <td><b>LOẠI TÀI KHOẢN XÁC ĐỊNH KẾT QUẢ KINH DOANH</b></td>
		   <td/>
		   <td/>
		   <td/>
		 <td/>
		   <td/>
		   <td/>
        </tr>
          <tr>
		    <td><b>911</b></td>
            <td><b>Xác định kết quả kinh doanh</b></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct911"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct911"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct911"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct911"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct911"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct911"/></td>
        </tr>
		<tr>
		    <td>9111</td>
            <td>Xác định kết quả kinh doanh từ giao dịch bên ngoài</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct9111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct9111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct9111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct9111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct9111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct9111"/></td>
        </tr>
		<tr>
		    <td>9112</td>
            <td>Xác định kết quả kinh doanh từ giao dịch nội bộ</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct9112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct9112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct9112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct9112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct9112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct9112"/></td>
        </tr>
		<tr>
		 <td/>
           <td><b>TÀI KHOẢN LOẠI 0</b></td>
		   <td/>
		   <td/>
		   <td/>
		 <td/>
		   <td/>
		   <td/>
        </tr>
          <tr>
		    <td>001</td>
            <td>Tài sản thuê ngoài</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct001"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct001"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct001"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct001"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct001"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct001"/></td>
        </tr>
		<tr>
		    <td>002</td>
            <td>Vật tư, hàng hóa, TSCĐ nhận giữ hộ, nhận gia công</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct002"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct002"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct002"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct002"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct002"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct002"/></td>
        </tr>
		<tr>
		    <td>003</td>
            <td>Hàng hóa nhận bán hộ, nhận ký gửi</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct003"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct003"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct003"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct003"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct003"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct003"/></td>
        </tr>
		<tr>
		    <td>004</td>
            <td>Nợ khó đòi đã xử lý</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct004"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct004"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct004"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct004"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct004"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct004"/></td>
        </tr>
		<tr>
		    <td>005</td>
            <td>Công cụ dụng cụ lâu bền đang sử dụng</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct005"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct005"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct005"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct005"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct005"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct005"/></td>
        </tr>
		<tr>
		    <td>006</td>
            <td>Công cụ dụng cụ lâu bền đang sử dụng</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct006"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct006"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct006"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct006"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct006"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct006"/></td>
        </tr>
		<tr>
		    <td>007</td>
            <td>Ngoại tệ các loại</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct007"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct007"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct007"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct007"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct007"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct007"/></td>
        </tr>
		<tr>
		    <td>008</td>
            <td>Lãi cho vay quá hạn khó có khả năng thu được</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct008"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct008"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct008"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct008"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct008"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct008"/></td>
        </tr>
 </table>
 </div>	
 </div>
    <br/><br/>
    
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC71-BCDTK">   
</xsl:call-template>


<div id="sigDiv"/>
</td>
</tr>


</table>
</xsl:if>
	</xsl:template>		
</xsl:stylesheet>