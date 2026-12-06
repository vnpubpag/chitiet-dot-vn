<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếễọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_Pxuat_NhaIn">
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
				<td class="align-c">
				<i>Hà Nội, ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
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
 <xsl:template name="tkhaiFooter_Pxuat_NhaIn">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<br/>
	<div class="footer_div">
		<table width="100%">
		<tr>
				<td width="35%">
					<br/>
					

				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				
				</td>
				
		</tr>
		
			<tr>
				
				<td width="35%" class="align-c">
				
					<b>NGƯỜI LẬP BIỂU</b>				
					<br/><i>(Ký, ghi rõ họ tên)</i><br/>	
					 
				</td>
				<td width="35%" class="align-c">
					<b>NGƯỜI NHẬN HÀNG</b>
					<br/>
					<i> (Ký, ghi rõ họ tên)</i>
					</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="30%" class="align-c">
					<b>THỦ TRƯỞNG ĐƠN VỊ</b>
					<br/>
					<i> (Ký, ghi rõ họ tên)</i>
					</td>
				</xsl:if>
				
			</tr>
		
			<tr>
				
				<td width="35%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$tkchinh/nguoiLapBieu"/>
					</td>
				<td width="35%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$tkchinh/nguoiNhanHang"/>
				</td>
				<td width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$tkchinh/thuTruongDV"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
     
	<xsl:template match="/">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		 <xsl:variable name="moTaBieuMau" select="''"/>
		 <xsl:call-template name="tkhaiHeader_Pxuat_NhaIn">
		<xsl:with-param name="mauTKhai" select="'CTT24/TEM'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		<table width="100%">
			<tr>
			<td/>
			<td width="38%"/>
			<td>
					
					<br/>
					
					<b>Số: </b>
					<xsl:value-of select="$tkchinh/TTchung/soPhieu"/>
			</td>
			</tr>
			<tr>
			<td/>
			<td/>
			<td>
					
					<b>Biên bản nghiệm thu: </b>
					<xsl:value-of select="$tkchinh/TTchung/bienBanNT"/>
			</td>
			</tr>
			<tr>
					
					
					<td width="18%">
					
					            <b>Xuất cho:</b>
					
					</td>
					
					<td colspan="2">Tổng Cục Thuế
					</td>
			</tr>
			<tr>
					
					<td width="18%">
					            <b>Từ kho: </b> 
					</td>
					<td colspan="2">
					<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
			</tr>
			<tr>
					<td width="18%">
					            <b>Nơi nhận: </b> 
							
					</td>
					<td colspan="2">
					<xsl:value-of select="$tkchinh/TTchung/tenCQT"/>
					</td>
			</tr>
			
			<tr>
					<td width="18%">
					            <b>Lý do xuất: </b> 
					</td>
					<td colspan="2">
					<xsl:value-of select="$tkchinh/TTchung/lyDoXuat"/>
					</td>
			</tr>
			<tr>
					<td width="18%">
					            <b>Hợp đồng:</b>
						
					</td>
					<td colspan="2">
					Số <xsl:value-of select="$tkchinh/TTchung/soHD"/>       Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTchung/ngayHD,'dd/mm/yyyy')"/>
					</td>
			</tr>
			<tr>
					<td width="18%">
					            <b>Ghi chú: </b>
					</td>
					<td colspan="2">
					<xsl:value-of select="$tkchinh/TTchung/ghiChu"/>
					</td>
			</tr>
			
			<tr>
				<td colspan="3" class="align-r">
					<i>Đơn vị tính: Tem</i>
				</td>
			</tr>
		</table>
			<table class="tkhai_table">		
			
				
					<tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Tên tem</b></td>
						   <td class="align-c"><b>Ký hiệu mẫu</b></td>
						   <td class="align-c"><b>Ký hiệu</b></td>
						   <td class="align-c"><b>Từ số</b></td>
							<td class="align-c"><b>Đến số</b></td>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Đơn giá vốn</b></td>
							<td class="align-c"><b>Trị giá vốn (VNĐ)</b></td>
							
					</tr>
					<tr>
						   <td class="align-c"><b>(1)</b></td>
						   <td class="align-c"><b>(2)</b></td>
						   <td class="align-c"><b>(3)</b></td>
						   <td class="align-c"><b>(4)</b></td>
						   <td class="align-c"><b>(5)</b></td>
						   <td class="align-c"><b>(6)</b></td>
						   <td class="align-c"><b>(7)</b></td>
						   <td class="align-c"><b>(8)</b></td>
							<td class="align-c"><b>(9)=(7)x(8)</b></td>						
					</tr>
					<xsl:for-each select="$tkchinh/NDPXuat/DSHangHoa/HangHoa">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows"/></td>
									<td class="align-l"><xsl:value-of select="tenTem"/></td>
									
									<td class="align-c"><xsl:value-of select="kHMau"/></td>
									<td class="align-c"><xsl:value-of select="kHieu"/></td>		
									<td class="align-c"><xsl:value-of select="tuSo"/></td>
									<td class="align-c"><xsl:value-of select="denSo"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(sLTem)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(donGia)"/></td>	
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tTien)"/></td>
								 	
								</tr>
					</xsl:for-each>
					<tr>
					<td/>
					<td colspan="5" class="align-c"><b>Tổng cộng</b></td>
					
					<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/NDPXuat/TongSo/tongSLTem)"/></b></td>
					<td/>
					<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/NDPXuat/TongSo/tongTTien)"/></b></td>
					</tr>
			</table>
		</div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
	<xsl:call-template name="tkhaiFooter_Pxuat_NhaIn"/>
		
		
<div id="sigDiv"/>
</td>
</tr>
</table>		


	</xsl:template>		
</xsl:stylesheet>