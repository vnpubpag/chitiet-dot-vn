<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_Pxuat_ThuocLa">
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
	<td class="align-c" colspan="2">
						Ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/>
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
			<tr>
					<td width="18%">
					            <b>Ngày xuất phiếu: </b> 
							
					</td>
					<td colspan="2">
					<xsl:value-of select="$tkchinh/TTchung/ngayXuatPhieu"/>
					</td>
			</tr>
			
		</table>
			<table class="tkhai_table">		
			
				
					<tr>
						    <td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Mã QR</b></td>
						    <td class="align-c" rowspan="2"><b>Ký hiệu mẫu tem</b></td>
						    <td class="align-c" rowspan="2"><b>Ký hiệu tem</b></td>
							<td class="align-c" rowspan="2"><b>Từ số tem</b></td>
							<td class="align-c" rowspan="2"><b>Đến số tem</b></td>
							<td class="align-c" rowspan="2"><b>Tên hàng hóa</b></td>
							<td class="align-c" rowspan="2"><b>Thời gian sản xuất</b></td>
							<td class="align-c" colspan="3"><b>Đơn vị đo lường</b></td>
							<!-- <td class="align-c" rowspan="2"><b>Đơn giá bán sản phẩm (VNĐ)</b></td> -->
					</tr>
					<tr>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Lít/chai hoặc điếu/bao</b></td>
							<td class="align-c"><b>Đơn giá bán sản phẩm (VNĐ)</b></td>
					</tr>
					<xsl:for-each select="$tkchinh/NDPXuat/DSQRTEM/CTIET_DSQRTEM/CTIET_HHOA">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows"/></td>
									<td class="align-l">
										<xsl:value-of select="maQr"/>
									</td>

									<td class="align-c">
										<xsl:value-of select="../../kHMau"/>
									</td>

									<td class="align-c">
										<xsl:value-of select="../../kHieu"/>/<xsl:value-of select="../../nam"/>
									</td>

									<td class="align-c">
										<xsl:value-of select="tuSo"/>
									</td>

									<td class="align-c">
										<xsl:value-of select="denSo"/>
									</td>

									<td class="align-c">
										<xsl:value-of select="tenHangHoa"/>
									</td>

									<td class="align-c">
										<xsl:if test="string-length(thoiGianSanXuat) &gt; 7">
											<xsl:value-of select="ihtkk:stringDatetime(thoiGianSanXuat,'dd/mm/yyyy')"/>
										</xsl:if>
										<xsl:if test="string-length(thoiGianSanXuat) = 7">
											<xsl:value-of select="ihtkk:stringDatetime(thoiGianSanXuat,'mm/yyyy')"/>
										</xsl:if>
									</td>
									<td class="align-c">
										<xsl:value-of select="ihtkk:formatNumber(soLuong)"/>
									</td>
									<td class="align-c">
										<xsl:value-of select="donViDoLuong"/>
									</td>
									<td class="align-c">
										<xsl:value-of select="ihtkk:formatNumber(donGia)"/>
									</td>
								</tr>
					</xsl:for-each>
					<tr>
						<td colspan="6" class="align-c"><b>Tổng cộng số thùng</b></td>
						<td colspan="5" class="align-c"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongThung)"/></b></td>
					</tr>
					<tr>
						<td colspan="6" class="align-c"><b>Tổng cộng số block</b></td>
						<td colspan="5" class="align-c"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongBlock)"/></b></td>
					</tr>
					<tr>
						<td colspan="6" class="align-c"><b>Tổng tem</b></td>
						<td colspan="5" class="align-c"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongTem)"/></b></td>
					</tr>
					<tr>
						<td colspan="6" class="align-c"><b>Tổng cộng</b></td>
						<td colspan="5" class="align-c"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tong)"/></b></td>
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