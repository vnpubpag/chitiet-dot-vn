<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếễọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_Pxuat_ThuocLa">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table width="100%">
				<tr>
					
					<td class="align-c" colspan="2">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập - Tự do - Hạnh phúc</b>
						<br/>-------------------
						<br/>
					
						
					
					</td>
					
				</tr>
				<tr>
				<td/>
				<td class="align-c"/>
				</tr>
				
				<tr>
				
					<td class="tentkhai" colspan="2">
					<br/>		
		
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
						<br/>
					</td>
				</tr>
				
			</table>
					
		</div>
	</xsl:template>
     
     
	<xsl:template match="/">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		 <xsl:variable name="moTaBieuMau" select="''"/>
		 <xsl:call-template name="tkhaiHeader_Pxuat_ThuocLa">
		<xsl:with-param name="mauTKhai" select="'CTT24/TEM'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		<table width="100%">
			<tr>
			<td/>
			<td width="38%"/>
			</tr>
			<tr>
					
					
					<td width="18%">
					
					            <b>Mã số thuế:</b>
					
					</td>
					<td colspan="2">
					<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
			</tr>
			<tr>
					
					<td width="18%">
					            <b>Tên người nộp thuế: </b> 
					</td>
					<td colspan="2">
					<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
			</tr>
			<tr>
					<td width="18%">
					            <b>Cơ quan thuế nơi nộp: </b> 
							
					</td>
					<td colspan="2">
					<xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/>
					</td>
			</tr>
			<!-- <tr>
					<td width="18%">
					&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;<b>Từ số tem: </b> 
							
					</td>
					<td colspan='2'>
					<xsl:value-of select="$ttkthue/TKhaiThue/tuSo"/>
					</td>
			</tr>
			<tr>
					<td width="18%">
					&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;<b>Đến số tem: </b> 
							
					</td>
					<td colspan='2'>
					<xsl:value-of select="$ttkthue/TKhaiThue/denSo"/>
					</td>
			</tr> -->
			
		</table>
			<table class="tkhai_table">		
			
				
					<tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Mã QR</b></td>
						   <td class="align-c"><b>Ký hiệu mẫu tem</b></td>
						   <td class="align-c"><b>Ký hiệu tem</b></td>
						   <td class="align-c"><b>Năm phát hành</b></td>
							<td class="align-c"><b>Số hiệu block/thùng/tem</b></td>
							<td class="align-c"><b>Số nhảy của tem đầu tiên trong thùng/block/tem</b></td>
							<td class="align-c"><b>Số nhảy của tem cuối cùng trong thùng/block/tem</b></td>
							<!-- <td class="align-c"><b>Dãy số nhảy của tem</b></td> -->
							<td class="align-c"><b>Đơn vị tính</b></td>
							
					</tr>
					<xsl:for-each select="$tkchinh/NDPXuat/DSHangHoa/HangHoa">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows"/></td>
									<td class="align-l"><xsl:value-of select="maQr"/></td>
									
									<td class="align-c"><xsl:value-of select="kHMau"/></td>
									<td class="align-c"><xsl:value-of select="kHieu"/></td>		
									<td class="align-c"><xsl:value-of select="nam"/></td>
									<td class="align-c"><xsl:value-of select="maLo"/></td>
									<td class="align-c"><xsl:value-of select="tuSo"/></td>
									<td class="align-c"><xsl:value-of select="denSo"/></td>
									<!-- <td class="align-c"><xsl:value-of select="daySo"/></td> -->
									<td class="align-c"><xsl:if test="dVTinh = 'S' ">Tem</xsl:if><xsl:if test="dVTinh = 'B' ">Block</xsl:if><xsl:if test="dVTinh = 'T' ">Thùng</xsl:if></td>
									<!-- <td class="align-c"><xsl:value-of select="dVTinh"/></td> -->
								 	
								</tr>
					</xsl:for-each>
					<tr>
						<td colspan="6" class="align-c"><b>Tổng cộng số thùng</b></td>
						<td colspan="5" class="align-c"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/NDPXuat/tongThung)"/></b></td>
					</tr>
					<tr>
						<td colspan="6" class="align-c"><b>Tổng cộng số block</b></td>
						<td colspan="5" class="align-c"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/NDPXuat/tongBlock)"/></b></td>
					</tr>
					<tr>
						<td colspan="6" class="align-c"><b>Tổng tem</b></td>
						<td colspan="5" class="align-c"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/NDPXuat/tongTem)"/></b></td>
					</tr>
					<tr>
						<td colspan="6" class="align-c"><b>Tổng cộng</b></td>
						<td colspan="5" class="align-c"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/NDPXuat/tong)"/></b></td>
					</tr>
					
			</table>
		</div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		
		
<div id="sigDiv"/>
</td>
</tr>
</table>		


	</xsl:template>		
</xsl:stylesheet>