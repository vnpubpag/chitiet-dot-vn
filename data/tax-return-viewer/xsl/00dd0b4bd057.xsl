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
		
		
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_CCTT">	
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_CCTT"/>
			<xsl:call-template name="tkhaiHeader-pluc02-TMDT_ND252">
		<xsl:with-param name="mauTKhai" select="'01-1/CCTT-TMĐT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'PHỤ LỤC THÔNG TIN CHUNG'"/>
		<xsl:with-param name="ghiChuPL" select="''"/>
	  </xsl:call-template>
	  
	  <div class="ndungtkhai_div">	
			<div class="content">
		<table class="tkhai_table">
			<tr>
				<td class="align-c" rowspan="2"><b>STT</b></td>
					<td class="align-c" rowspan="2"><b>Mã quản lý trên sàn giao dịch TMĐT của người bán là cá nhân, hộ kinh doanh (Nhà cung cấp)</b></td>
				<td class="align-c" rowspan="2"><b>Loại hình</b></td>
				<td class="align-c" rowspan="2"><b>Email liên hệ</b></td>
				<td class="align-c" rowspan="2"><b>Số điện thoại liên hệ đăng ký trên Sàn</b></td>
				<td class="align-c" colspan="5"><b>Thông tin địa chỉ trụ sở của tổ chức, cá nhân, hộ kinh doanh cung cấp hàng hóa dịch vụ thông qua</b></td>
				<td class="align-c" colspan="5"><b>Thông tin địa chỉ nơi thường trú của cá nhân, hộ kinh doanh cung cấp hàng hóa dịch vụ thông qua Sàn</b></td>	
			</tr>
			<tr>
				<td class="align-c"><b>Quốc gia</b></td>
				<td class="align-c"><b>Tỉnh/thành phố</b></td>
				<td class="align-c"><b>Xã/phường/đặc khu</b></td>
				<td class="align-c"><b>Số nhà đường, phố</b></td>
				<td class="align-c"><b>Quốc gia</b></td>
				<td class="align-c"><b>Tỉnh/thành phố</b></td>
				<td class="align-c"><b>Phường/xã/thị trấn</b></td>
				<td class="align-c"><b>Số nhà đường, phố</b></td>
			</tr>
			<td class="align-l" colspan="16"><b>I. Thông tin chung nhà cung cấp trong nước </b></td>
			 <xsl:for-each select="$pl01/ThongTinNCCTrongNuoc">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="maQuanLyTrenSan"/></td>
							  <td class="align-c"><xsl:value-of select="tenLoaiHinh"/></td>
							  <td class="align-c"><xsl:value-of select="email"/></td>
							  <td class="align-c"><xsl:value-of select="soDienThoai"/></td>
							  <td class="align-c"><xsl:value-of select="TTDiaChiTruSo/quocgia_ten"/></td>
							   <td class="align-c"><xsl:value-of select="TTDiaChiTruSo/tinh_tp_ten"/></td>
							   <td class="align-c"><xsl:value-of select="TTDiaChiTruSo/phuong_xa_ten"/></td>
							    <td class="align-c"><xsl:value-of select="TTDiaChiTruSo/soNha"/></td>
								 <td class="align-c"><xsl:value-of select="TTDiaChiThuongTru/quocgia_ten"/></td>
							   <td class="align-c"><xsl:value-of select="TTDiaChiThuongTru/tinh_tp_ten"/></td>
							   <td class="align-c"><xsl:value-of select="TTDiaChiThuongTru/phuong_xa_ten"/></td>
							    <td class="align-c"><xsl:value-of select="TTDiaChiThuongTru/soNha"/></td>
							</tr>
							</xsl:for-each>	
							<td class="align-l" colspan="16"><b>II. Thông tin chung nhà cung cấp nước ngoài </b></td>
							 <xsl:for-each select="$pl01/ThongTinNCCNuocNgoai">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="maQuanLyTrenSan"/></td>
							  <td class="align-c"><xsl:value-of select="tenLoaiHinh"/></td>
							  <td class="align-c"><xsl:value-of select="email"/></td>
							  <td class="align-c"><xsl:value-of select="soDienThoai"/></td>
							  <td class="align-c"><xsl:value-of select="TTDiaChiTruSo/quocgia_ten"/></td>
							   <td class="align-c"><xsl:value-of select="TTDiaChiTruSo/tinh_tp_ten"/></td>
							   <td class="align-c"><xsl:value-of select="TTDiaChiTruSo/phuong_xa_ten"/></td>
							    <td class="align-c"><xsl:value-of select="TTDiaChiTruSo/soNha"/></td>
								 <td class="align-c"><xsl:value-of select="TTDiaChiThuongTru/quocgia_ten"/></td>
							   <td class="align-c"><xsl:value-of select="TTDiaChiThuongTru/tinh_tp_ten"/></td>
							   <td class="align-c"><xsl:value-of select="TTDiaChiThuongTru/phuong_xa_ten"/></td>
							    <td class="align-c"><xsl:value-of select="TTDiaChiThuongTru/soNha"/></td>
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