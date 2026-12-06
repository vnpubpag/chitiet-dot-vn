<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader-pluc02-TMDT_ND252">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL2"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<!-- mới -->
				<tr>
					<td class="align-c" colspan="3" style="width:80%">
						<b>PHỤ LỤC</b>
					</td>
					<td style="width:17% vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/><i>
									<xsl:value-of select="$moTaBieuMau"/>
								</i>
                    </div>
						</div>
					</td>
				</tr>
				
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="3">
						<i>
							<xsl:value-of select="$ghiChuPL"/>
						</i>
					</td>
				</tr>
				<tr>
					<td class="align-c"><b/> Kỳ dữ liệu: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<!-- end -->
				
			</table>
			<br/>
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>[01] Tên Công ty: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[02] Mã số thuế: </b><xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[03] Cơ quan Thuế quản lý: </b><xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/>
					</td>
				</tr>
			</table>
			<br/>
		</div>
	</xsl:template>
     
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Nghị định số 252/2026/NĐ-CP ngày 30 tháng 6 năm 2026)'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		
		
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_3_CCTT">	
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_3_CCTT"/>
			<xsl:call-template name="tkhaiHeader-pluc02-TMDT_ND252">
		<xsl:with-param name="mauTKhai" select="'01-3/CCTT-TMĐT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'PHỤ LỤC TÀI KHOẢN NGÂN HÀNG'"/>
		<xsl:with-param name="ghiChuPL" select="''"/>
	  </xsl:call-template>
	  
	  <div class="ndungtkhai_div">	
			<div class="content">
		<table class="tkhai_table">
			<tr>
				<td class="align-c" rowspan="1"><b>STT</b></td>
					<td class="align-c" rowspan="1"><b>Mã quản lý trên sàn giao dịch TMĐT của người bán là cá nhân, hộ kinh doanh (Nhà cung cấp)</b></td>
				<td class="align-c" rowspan="1"><b>Số tài khoản</b></td>
				<td class="align-c" rowspan="1"><b>Chủ tài khoản</b></td>
				<td class="align-c" rowspan="1"><b>Mã ngân hàng</b></td>
				<td class="align-c" rowspan="1"><b>Tên ngân hàng</b></td>
			</tr>
			<td class="align-l" colspan="7"><b>I. Thông tin tài khoản nhà cung cấp trong nước  </b></td>
			 <xsl:for-each select="$pl01/ThongTinTKNCCTrongNuoc">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="maQuanLyTrenSan"/></td>
							  <td class="align-c"><xsl:value-of select="soTaiKhoan"/></td>
							  <td class="align-c"><xsl:value-of select="chuTaiKhoan"/></td>
							  <td class="align-c"><xsl:value-of select="ma_NganHang"/></td>
							  <td class="align-c"><xsl:value-of select="ten_NganHang"/></td>
							</tr>
							</xsl:for-each>	
			<td class="align-l" colspan="7"><b>II. Thông tin tài khoản nhà cung cấp nước ngoài  </b></td>
			 <xsl:for-each select="$pl01/ThongTinTKNCCNuocNgoai">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="maQuanLyTrenSan"/></td>
							  <td class="align-c"><xsl:value-of select="soTaiKhoan"/></td>
							  <td class="align-c"><xsl:value-of select="chuTaiKhoan"/></td>
							  <td class="align-c"><xsl:value-of select="ma_NganHang"/></td>
							  <td class="align-c"><xsl:value-of select="ten_NganHang"/></td>
							</tr>
							</xsl:for-each>	
			
		</table>
</div>
</div>
	</xsl:if>
	<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</xsl:template>		
</xsl:stylesheet>