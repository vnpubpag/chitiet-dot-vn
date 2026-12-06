<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-BCTC99_GNDTL">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc_BCTC99_GNDTL">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template> <br/>

			</table>
		</div>
	</xsl:template><xsl:template name="BieuNguDatNuoc_BCTC99_GNDTL">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		
		
		<table>
				
				
				<table class="ttinnnt_table">
				<tr>
					<td class="align-c" rowSpan="2">
					<p>Đơn vị báo cáo: <xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></p>
					<p>Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>,<xsl:value-of select="$ttkthue/NNT/phuongXa"/>, <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></p>
					
					</td>
					<tr>
			<td style="width:30%;text-align:center">
				<b>Mẫu số B01b– DN</b>

<br/><i>(Kèm theo Thông tư số 99/2025/TT-BTC ngày 27 tháng 10 năm 2025 của Bộ trưởng Bộ Tài chính)</i>
				
            </td>
		
		</tr>
					
				</tr>
				
				<tr>
				<td class="align-c" colspan="2">
					<br/>
		<b>
						BÁO CÁO TÌNH HÌNH TÀI CHÍNH GIỮA NIÊN ĐỘ<br/>(Dạng tóm lược)
						 </b>
						
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					
					Tại ngày <xsl:value-of select="ihtkk:stringDatetime($denNgay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($denNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($denNgay,'yyyy')"/>
					</td>
				</tr>
				
				
			</table>
			</table>
		
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC99_GND">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
			<table width="100%">
				<td class="align-c" width="30%">								
                                    <b>Người lập</b><br/>(Ký, họ tên) 
									<br/><xsl:value-of select="$tkchinh/PhanKy/nguoiLapBieu"/>
									<br/>
				</td>       
				<td class="align-c" width="30%">								
                                    <b>Kế toán trưởng </b><br/>(Ký,  họ tên) 
									<br/><xsl:value-of select="$tkchinh/PhanKy/keToanTruong"/>
									<br/>
				</td>       
				<td class="align-c" width="40%">								
                                    <i>Phê duyệt ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'dd')"/> 
									tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'mm')"/> 
									năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'yyyy')"/></i><br/>
									<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b><br/><i>(Ký, họ tên, đóng dấu) </i>
									<br/><xsl:value-of select="$tkchinh/PhanKy/NguoiDaiDien"/>
									<br/>
				</td>
			</table>		
				
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 99/2025/TT-BTC ngày 27 tháng 10 năm 2025 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:call-template name="tkhaiHeader-BCTC99_GNDTL">
		<xsl:with-param name="mauTKhai" select="'B 01b– DN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		  
		  
<!-- BẢNG CÂN ĐỐI KẾ TOÁN -->
   
<div class="ndungtkhai_div">
<div class="content">
<br/>
<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
            <td class="align-c"><b>TÀI SẢN </b></td>
            <td class="align-c"><b>Mã số </b></td>
            <td class="align-c"><b>Thuyết minh </b></td>
            <td class="align-c"><b>Số cuối Quý </b></td>
            <td class="align-c"><b>Số đầu  năm </b></td>
        </tr>
        <tr>
            <td class="align-c"><b>(1)</b></td>
            <td class="align-c"><b>(2) </b></td>
            <td class="align-c"><b>(3) </b></td>
            <td class="align-c"><b>(4) </b></td>
            <td class="align-c"><b>(5) </b></td>
        </tr>
<!-- Tai san -->
        <tr>
            <td class="align-c"><b>A – TÀI SẢN NGẮN HẠN </b><br/> (100=110+120+130+140+150+160) </td>
            <td class="align-c"><b>100</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct100"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiQuy/ct100)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct100)"/></b></td>
          </tr>
        <tr>
            <td class="align-l">I. Tiền và các khoản tương đương tiền</td>
            <td class="align-c">110</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct110"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiQuy/ct110)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct110)"/></td>
        </tr>
        <tr>
            <td class="align-l">II. Đầu tư tài chính ngắn hạn</td>
            <td class="align-c">120</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct120"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct120"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct120"/></td>
        </tr>
        <tr>
            <td class="align-l">III. Các khoản phải thu ngắn hạn</td>
            <td class="align-c">130</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct130"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiQuy/ct130)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct130)"/></td>
        </tr>
        <tr>
            <td class="align-l">IV. Hàng tồn kho</td>
            <td class="align-c">140</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct140"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiQuy/ct140)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct140)"/></td>
        </tr>
        <tr>
            <td class="align-l">V. Tài sản ngắn hạn khác</td>
            <td class="align-c">150</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct150"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiQuy/ct150)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct150)"/></td>
        </tr>
		 <tr>
            <td class="align-l">VI. Tài sản ngắn hạn khác</td>
            <td class="align-c">160</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct160"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiQuy/ct160)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct160)"/></td>
        </tr>
        <tr>
            <td class="align-c"><b>B - TÀI SẢN DÀI HẠN</b> <br/> (200 = 210 + 220 + 230 + 240 + 250 + 260 + 270)</td>
            <td class="align-c"><b>200</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct200"/></b></td>
            <td class="align-r"><b><xsl:value-of select="$tkchinh/SoCuoiQuy/ct200"/></b></td>
            <td class="align-r"><b><xsl:value-of select="$tkchinh/SoDauNam/ct200"/></b></td>
        </tr>
        <tr>
            <td class="align-l">I. Các khoản phải thu dài hạn </td>
            <td class="align-c">210</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct210"/></td>
            <td class="align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct210"/></td>
            <td class="align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct210"/></td>
        </tr>
        <tr>
            <td class="align-l">II. Tài sản cố định</td>
            <td class="align-c">220</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct220"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct220"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct220"/></td>
        </tr>
		        <tr>
            <td class="align-l">III. Tài sản sinh học dài hạn</td>
            <td class="align-c">230</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct230"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct230"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct230"/></td>
        </tr>
         <tr>
            <td class="align-l">IV. Bất động sản đầu tư</td>
            <td class="align-c">240</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct240"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct240"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct240"/></td>
        </tr>
        <tr>
            <td class="align-l">V. Tài sản dở dang dài hạn</td>
            <td class="align-c">250</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct250"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct250"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct250"/></td>
        </tr>
       
        <tr>
            <td class="align-l">VI. Đầu tư tài chính dài hạn</td>
            <td class="align-c">260</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct260"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiQuy/ct260)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct260)"/></td>
        </tr>
		 <tr>
            <td class="align-l">VII. Tài sản dài hạn khác</td>
            <td class="align-c">270</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct270"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiQuy/ct270)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct270)"/></td>
        </tr>
        <tr>
            <td class="align-c"><b>TỔNG CỘNG TÀI SẢN (280 = 100 + 200)</b></td>
            <td class="align-c"><b>280</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct280"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiQuy/ct280)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct280)"/></b></td>
        </tr>
         <tr>
            <td class="align-c"><b>NGUỒN VỐN</b></td>
            <td class="align-c"/>
            <td class="align-l"><b/></td>
            <td class="align-r"><b/></td>
            <td class="align-r"><b/></td>
        </tr>
         <tr>
            <td class="align-c"><b>A - NỢ PHẢI TRẢ (300 = 310+ 330)</b></td>
            <td class="align-c"><b>300</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct300"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiQuy/ct300)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct300)"/></b></td>
        </tr>
          <tr>
            <td class="align-l">I. Nợ ngắn hạn</td>
            <td class="align-c">310</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct310"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct310"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct310"/></td>
        </tr>
        <tr>
            <td class="align-l">II. Nợ dài hạn</td>
            <td class="align-c">330</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct330"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct330"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct330"/></td>
        </tr>
       <tr>
            <td class="align-c"><b>B - VỐN CHỦ SỞ HỮU (400 = 410 + 430)</b></td>
            <td class="align-c"><b>400</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct400"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiQuy/ct400)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct400)"/></b></td>
        </tr>
          
       <tr>
            <td class="align-c"><b>TỔNG CỘNG NGUỒN VỐN (440 = 300 + 400)</b></td>
            <td class="align-c"><b>440</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct440"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiQuy/ct440)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct440)"/></b></td>
        </tr>  
 </table>
 </div>	
 </div>
    <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC99_GND">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table>  
<br/><br/><br/>
		
</xsl:template>		
</xsl:stylesheet>