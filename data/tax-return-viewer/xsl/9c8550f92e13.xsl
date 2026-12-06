<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_05DK_TH_CBT">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<!--<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>-->
				</tr>
				<tr>
					<td class="align-c"><b>HỒ SƠ TỔNG HỢP ĐIỀU CHỈNH, BỔ SUNG THÔNG TIN ĐĂNG KÝ THUẾ CÁ NHÂN</b> 
					</td>
				</tr>
				
				
							
			</table>
			<br/>
						
			
		</div>
		
	</xsl:template>
 <xsl:template name="tkhaiFooter_05DK_TH_CBT">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

	<br/><span>Tôi xin cam đoan những nội dung trong bản kê khai này là đúng theo thông tin đăng ký thuế/thông tin thay đổi của cá nhân đã ủy quyền và chịu trách nhiệm trước pháp luật về những nội dung đã kê khai./. </span>
	<div class="footer_div">
		
		<table boder="1"> 
			<tr>
				
				<td class="align-r">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			
		</table>
		</div>
		
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		 <!--<xsl:variable name="moTaBieuMau" select="" />-->
		 <xsl:call-template name="tkhaiHeader_05DK_TH_CBT">
		<!--<xsl:with-param name="mauTKhai"   select="'05-ĐK-TH-TCT'"/>-->
		<!--<xsl:with-param name="moTaBieuMau"   select="$moTaBieuMau"/>-->
	  </xsl:call-template>
		<div class="ndungtkhai_div">
            <div class="content">
            <xsl:if test="$tkchinh/dangKyThue='true' or $tkchinh/dangKyThue='1'">
          	
				<table class="tkhai_table">
					<tr>
						<td class="align-c" rowspan="2"> <b>STT</b></td>
						<td class="align-c" rowspan="2"><b>Họ và tên người nộp thuế</b></td>
						<td class="align-c" rowspan="2"><b>Ngày sinh</b></td>
						<td class="align-c" rowspan="2"><b>Giới tính</b></td>
						<td class="align-c" rowspan="2"><b>Quốc tịch</b></td>
						<td class="align-c" rowspan="2"><b>Loại giấy tờ tùy thân của cá nhân (CMND/CCCD/Hộ chiếu)</b></td>
						<td class="align-c" rowspan="2"><b>Số giấy tờ</b></td>
						<td class="align-c" rowspan="2"><b>Ngày cấp</b></td>
						<td class="align-c" rowspan="2"><b>Nơi cấp</b></td>
						<td class="align-c" colspan="5"><b>Địa chỉ nơi thường trú</b></td>
						<td class="align-c" colspan="4"><b>Địa chỉ hiện tại</b></td>
						<td class="align-c" rowspan="2"><b>Điện thoại liên hệ</b></td>
						<td class="align-c" rowspan="2"><b>Email</b></td>
					</tr>
				
					<tr>
						<td class="align-c"><b>Số nhà/ đường phố</b></td>
						<td class="align-c"><b>Xã, phường</b></td>
						<td class="align-c"><b>Quận, huyện</b></td>
						<td class="align-c"><b>Tỉnh, thành phố</b></td>
						<td class="align-c"><b>Quốc gia</b></td>
						<td class="align-c"><b>Số nhà/ đường phố</b></td>
						<td class="align-c"><b>Xã, phường</b></td>
						<td class="align-c"><b>Quận, huyện</b></td>
						<td class="align-c"><b>Tỉnh, thành phố</b></td>
					</tr>
                    <xsl:for-each select="$tkchinh/DSachCNDangkyMST">
									<xsl:variable name="currentRows" select="position()"/>
						<tr>
							 <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-l"><xsl:value-of select="ct08"/></td>
							 <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct09,'dd/mm/yyyy')"/></td>
							 <td class="align-c"><xsl:value-of select="ct10"/></td>
							 <td class="align-c"><xsl:value-of select="ct11"/></td>
							 <td class="align-l"><xsl:value-of select="ct12_ten"/></td>
							 <td class="align-l"><xsl:value-of select="ct13"/></td>
							 <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct14,'dd/mm/yyyy')"/></td>
							 <td class="align-l"><xsl:value-of select="ct15_ten"/></td>
							 <td class="align-l"><xsl:value-of select="DChokhau/ct18"/></td>
							 <td class="align-l"><xsl:value-of select="DChokhau/ct21"/></td>
							 <td class="align-l"><xsl:value-of select="DChokhau/ct20"/></td>
							 <td class="align-l"><xsl:value-of select="DChokhau/ct19"/></td>
							 <td class="align-l"><xsl:value-of select="DChokhau/ct22"/></td>
							 <td class="align-l"><xsl:value-of select="DCcutru/ct23"/></td>
							 <td class="align-l"><xsl:value-of select="DCcutru/ct26"/></td>
							 <td class="align-l"><xsl:value-of select="DCcutru/ct25"/></td>
							 <td class="align-l"><xsl:value-of select="DCcutru/ct24"/></td>
							 <td class="align-l"><xsl:value-of select="ct27"/></td>
							 <td class="align-l"><xsl:value-of select="ct28"/></td>
							</tr>
							</xsl:for-each>
						</table>
				  </xsl:if>
				  
				  <xsl:if test="$tkchinh/thayDoiTTin='true' or $tkchinh/thayDoiTTin='1'">
          	
				<table class="tkhai_table">
					<tr>
						<td class="align-c" rowspan="2"> <b>STT</b></td>
						<td class="align-c" rowspan="2"><b>Mã số thuế (ghi trong trường hợp thay đổi thông tin</b></td>
						<td class="align-c" rowspan="2"><b>Họ và tên người nộp thuế</b></td>
						<td class="align-c" rowspan="2"><b>Ngày sinh</b></td>
						<td class="align-c" rowspan="2"><b>Giới tính</b></td>
						<td class="align-c" rowspan="2"><b>Quốc tịch</b></td>
						<td class="align-c" rowspan="2"><b>Sống ở nước ngoài</b></td>
						<td class="align-c" rowspan="2"><b>CMND kê khai sai</b></td>
						<td class="align-c" rowspan="2"><b>Loại giấy tờ tùy thân của cá nhân (CMND/CCCD/Hộ chiếu)</b></td>
						<td class="align-c" rowspan="2"><b>Số giấy tờ</b></td>
						<td class="align-c" rowspan="2"><b>Ngày cấp</b></td>
						<td class="align-c" rowspan="2"><b>Nơi cấp</b></td>
						<td class="align-c" colspan="5"><b>Địa chỉ nơi thường trú</b></td>
						<td class="align-c" colspan="4"><b>Địa chỉ hiện tại</b></td>
						<td class="align-c" rowspan="2"><b>Điện thoại liên hệ</b></td>
						<td class="align-c" rowspan="2"><b>Email</b></td>
					</tr>
				
					<tr>
						<td class="align-c">Số nhà/ đường phố</td>
						<td class="align-c">Xã, phường</td>
						<td class="align-c">Quận, huyện</td>
						<td class="align-c">Tỉnh, thành phố</td>
						<td class="align-c">Quốc gia</td>
						<td class="align-c">Số nhà/ đường phố</td>
						<td class="align-c">Xã, phường</td>
						<td class="align-c">Quận, huyện</td>
						<td class="align-c">Tỉnh, thành phố</td>
					</tr>
                    <xsl:for-each select="$tkchinh/DSachCNDangkyMST">
									<xsl:variable name="currentRows" select="position()"/>
						<tr>
							 <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-c"><xsl:value-of select="ct07"/></td>
							 <td class="align-l"><xsl:value-of select="ct08"/></td>
							 <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct09,'dd/mm/yyyy')"/></td>
							 <td class="align-c"><xsl:value-of select="ct10"/></td>
							 <td class="align-c"><xsl:value-of select="ct11"/></td>
							 <td class="align-c">
							      <xsl:if test="songNuocNgoai = 'true'"> [x]</xsl:if>
							      <xsl:if test="songNuocNgoai = 'false'">[]</xsl:if>			
							      <xsl:if test="songNuocNgoai = '1'"> [x]</xsl:if>
							      <xsl:if test="songNuocNgoai = '0'">[]</xsl:if>				
							 </td>
							 <td class="align-c">
							      <xsl:if test="cmndKeKhaiSai = 'true'"> [x]</xsl:if>
							      <xsl:if test="cmndKeKhaiSai = 'false'">[]</xsl:if>			
							      <xsl:if test="cmndKeKhaiSai = '1'"> [x]</xsl:if>
							      <xsl:if test="cmndKeKhaiSai = '0'">[]</xsl:if>				
							 </td>
							 <td class="align-l"><xsl:value-of select="ct12_ten"/></td>
							 <td class="align-l"><xsl:value-of select="ct13"/></td>
							 <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct14,'dd/mm/yyyy')"/></td>
							 <td class="align-l"><xsl:value-of select="ct15_ten"/></td>
							 <td class="align-l"><xsl:value-of select="DChokhau/ct18"/></td>
							 <td class="align-l"><xsl:value-of select="DChokhau/ct21"/></td>
							 <td class="align-l"><xsl:value-of select="DChokhau/ct20"/></td>
							 <td class="align-l"><xsl:value-of select="DChokhau/ct19"/></td>
							 <td class="align-l"><xsl:value-of select="DChokhau/ct22"/></td>
							 <td class="align-l"><xsl:value-of select="DCcutru/ct23"/></td>
							 <td class="align-l"><xsl:value-of select="DCcutru/ct26"/></td>
							 <td class="align-l"><xsl:value-of select="DCcutru/ct25"/></td>
							 <td class="align-l"><xsl:value-of select="DCcutru/ct24"/></td>
							 <td class="align-l"><xsl:value-of select="ct27"/></td>
							 <td class="align-l"><xsl:value-of select="ct28"/></td>
							</tr>
							</xsl:for-each>
						</table>
				  </xsl:if>
<table style="page-break-inside: avoid;">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter_05DK_TH_CBT"/>
	<br/>
<div id="sigDiv"/>
</td>
</tr>
</table>	
	</div>
		</div>
		
		
	</xsl:template>		
</xsl:stylesheet>