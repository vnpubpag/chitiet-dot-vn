<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_03_DK_TCT_BK01">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td class="align-c"><b>BẢNG KÊ <br/>Cửa hàng, cửa hiệu, kho hàng phụ thuộc</b> 
					<br/><i>(Kèm theo Mẫu số 03-ĐK-TCT)</i>
					</td>
					<td style="width:20% ; vertical-align: top;" rowSpan="4" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số:<b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>				
			</table>
				<table class="ttinnnt_table">
				<tr>
					<td colspan="3"><b>Tên người nộp thuế:</b> <xsl:value-of select="$ttkthue/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3"><b>Mã số thuế (nếu có):</b><xsl:value-of select="$ttkthue/mst"/>
					</td>
				</tr>
				
			</table>
			
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_03DK_TCT_105">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/ngayKy ">
					<td width="35%" class="align-c">
					<b>ĐẠI DIỆN HỘ KINH DOANH, CÁ NHÂN KINH DOANH</b>
					<br/>
					<i>(Ký và ghi rõ họ tên)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template> 
  
<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="PL" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_01_03_DK_TCT"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 105/2020/TT-BTC ngày 03/12/2020 của Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_03_DK_TCT_BK01">
		<xsl:with-param name="mauTKhai" select="'03-ĐK-TCT-BK01'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		
	  </xsl:call-template>
 	<div class="ndungtkhai_div">
            <div class="content">     	
		<table class="tkhai_table">
							  <tr>
								<td class="align-c" rowspan="1"><b>STT</b></td>
								<td class="align-c" rowspan="1"><b>Tên cửa hàng, cửa hiệu, kho hàng</b></td>
								<td class="align-c" rowspan="1"><b>Địa chỉ</b></td>
								<td class="align-c" rowspan="1"><b>Phường/xã</b></td>
								<td class="align-c" rowspan="1"><b>Quận/huyện</b></td>
								<td class="align-c" rowspan="1"><b>Tỉnh/thành phố</b></td>
							  </tr>
						<xsl:for-each select="$PL/CuaHangCuaHieu/ChiTietCuaHang">
												<xsl:variable name="currentRows" select="position()"/>
								<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"> <xsl:value-of select="tenCuaHang"/></td>
								<td class="align-l"> <xsl:value-of select="diaChi"/></td>
								<td class="align-l"> <xsl:value-of select="tenPhuong"/></td>
								<td class="align-l"> <xsl:value-of select="tenQuan"/></td>
								<td class="align-l"> <xsl:value-of select="tenTinh"/></td>						
								</tr>
								</xsl:for-each>
							   
		
</table>
  </div>
</div>  
	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter_03DK_TCT_105">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table> 

</xsl:template>		
</xsl:stylesheet>