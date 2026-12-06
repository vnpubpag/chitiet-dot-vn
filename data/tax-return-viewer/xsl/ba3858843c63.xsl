<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_05a_TT179">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:75%;text-align:center"/>
					<td style="width:25% ; vertical-align: top;" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số <xsl:value-of select="$mauTKhai"/><br/>
								<span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span>
							</div>
						</div>
					</td>
				</tr>
			</table><br/>
			
			<div style="width:100%;text-align:center"><b>BẢNG TỔNG HỢP TIỀN THUẾ, TIỀN PHẠT <br/>PHÁT SINH TRƯỚC NGÀY 01/7/2007 ĐẾN NAY CÒN NỢ</b><br/>
						<i>(Kèm theo công văn số <xsl:value-of select="$tkchinh/SoDeNghiXoaNo"/>  
						ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd/mm/yyyy')"/>
						của <xsl:value-of select="$ttkthue/NNT/tenNNT"/>)</i></div>

		</div><br/>

	</xsl:template>
<xsl:template name="tkhaiFooter_05_TT179">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/>
		<div class="footer_div">
			<table>
				<tr>
					<td/>
					<xsl:if test="$kskthue/TKhaiThue/ngayKy">
						<td style="width:30%;text-align:center">
						<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> 
						tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> 
						năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i><br/>
						<b>GIÁM ĐỐC</b>
						<br/>
						<i>(Ký, ghi rõ họ tên, đóng dấu)</i>
						</td>
					</xsl:if>
					<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
						<td style="width:30%;text-align:center"/>
					</xsl:if>
				</tr>
				<tr>
					<td/>
					<td style="width:30%;text-align:center">
						<br/>
						<br/>
						<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
					</td>
				</tr>
			</table>
			<br/>
		</div>
	</xsl:template>    
 
	<xsl:template match="/">
	    <xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 179/2013/TT-BTC ngày 02/12/2013'"/>
		
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_05a_TT179"/>	
		<xsl:variable name="pl05_a" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_05a_TT179"/>
		<xsl:call-template name="tkhaiHeader_05a_TT179">
			<xsl:with-param name="mauTKhai" select="'05a'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		</xsl:call-template>

		<!-- THÔNG TIN NGƯỜI NỘP THUẾ -->
	  <div style="padding-top: 6pt">          - Tên doanh nghiệp: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></div>
		
	  <div style="padding-top: 6pt">          - Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></div>
	  
	  <div style="padding-top: 6pt">            - Địa chỉ:  <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>,  <xsl:value-of select="$ttkthue/NNT/tenXaNNT"/>,  <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></div>

	  <!-- NỘI DUNG TỜ KHAI -->
	  <div class="ndungtkhai_div">
		<div class="content">
		  <div class="align-r">Đơn vị tiền: đồng</div>
		  <table class="tkhai_table">
			<tr>
			  <td class="align-c"><b>Chỉ tiêu</b></td>
			  <td class="align-c"><b>Thời điểm xác định giá trị doanh nghiệp để cổ phần hóa/giao, bán</b></td>
			  <td class="align-c"><b>Thời điểm chính thức chuyển sang công ty cổ phần</b></td>
			  <td class="align-c"><b>Ghi chú</b></td>
			</tr>
			<tr>
			  <td class="align-c">1</td>
			  <td class="align-c">2</td>
			  <td class="align-c">3</td>
			  <td class="align-c">4</td>
			</tr>

			<!-- I/ -->
			<tr>
			  <td class="align-j">
				<b>I/ Số tiền thuế, tiền phạt phát sinh trước ngày 01/7/2007 đến thời điểm DNNN chuyển đổi</b>
			  </td>
			  <td class="align-r">
				<xsl:value-of select="ihtkk:formatNumber($pl05_a/ThoiDiemDNNNChuyenDoi/tong_TienThoiDiemXacDinh)"/>
			  </td>
			  <td class="align-r">
				<xsl:value-of select="ihtkk:formatNumber($pl05_a/ThoiDiemDNNNChuyenDoi/tong_TienThoiDiemChinhThuc)"/>
			  </td>
			  <td class="align-c"/>
			</tr>

			<xsl:for-each select="$pl05_a/ThoiDiemDNNNChuyenDoi/CTietSoThueDeNghiGiaHan">
			  <tr>
				<td class="align-j"><xsl:value-of select="chi_Tieu"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(so_TienThoiDiemXacDinh)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(So_TienThoiDiemChinhThuc)"/></td>
				<td class="align-j"><xsl:value-of select="ghi_Chu"/></td>
			  </tr>
			</xsl:for-each>

			<!-- II/ -->
			<tr>
			  <td class="align-j">
				<b>II/ Số tiền thuế, tiền phạt phát sinh trước ngày 01/7/2007 đến nay còn nợ đề nghị xóa nợ</b>
			  </td>
			  <td class="align-r">
				<xsl:value-of select="ihtkk:formatNumber($pl05_a/DenNayConNoDNXN/tong_TienThoiDiemXacDinh)"/>
			  </td>
			  <td class="align-r">
				<xsl:value-of select="ihtkk:formatNumber($pl05_a/DenNayConNoDNXN/tong_TienThoiDiemChinhThuc)"/>
			  </td>
			  <td class="align-c"/>
			</tr>

			<xsl:for-each select="$pl05_a/DenNayConNoDNXN/CTietSoThueDeNghiGiaHan">
			  <tr>
				<td class="align-j"><xsl:value-of select="chi_Tieu"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(so_TienThoiDiemXacDinh)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(So_TienThoiDiemChinhThuc)"/></td>
				<td class="align-j"><xsl:value-of select="ghi_Chu"/></td>
			  </tr>
			</xsl:for-each>
		  </table>
		</div>
	  </div>
		
		
	<xsl:call-template name="tkhaiFooter_05_TT179"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>