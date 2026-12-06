<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/>
<xsl:template name="tkhaiFooter_TT89">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/ <br/>Ký điện tử/ Xác nhận điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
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
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>

	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30/06/2026 của Bộ Tài chính'"/>
		<!-- Phụ lục PLuc_01_PL_PSC -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_PL_PSC">
		<xsl:variable name="pl" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_PL_PSC"/>
		<xsl:call-template name="tkhaiHeader-PL01_PSC_TT89">
			<xsl:with-param name="mauTKhai" select="'01/PL-PSC'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="tenPL" select="'CHI TIẾT NGHĨA VỤ THUẾ CỦA CÁC NHÀ THẦU DẦU KHÍ'"/>
			<xsl:with-param name="ghiChuPL" select="'(Kèm theo các tờ khai thuế đối với dầu khí mẫu số 01/TK-PSC, 02/TAIN-PSC, 02/TNDN-PSC)'"/>
			<xsl:with-param name="ghuchuTK" select="' '"/>
			<xsl:with-param name="pluc" select="$pl"/>
		</xsl:call-template>
		<div class="ndungtkhai_div">
			<div class="content">
				<table class="tkhai_table">
					<tr>
						<td class="align-c" rowspan="2"><b>STT</b></td>
						<td class="align-c" colspan="2"><b>Nhà thầu dầu khí</b></td>
						<td class="align-c" colspan="3"><b>Thuế tài nguyên phát sinh phải nộp</b></td>
						<td class="align-c" colspan="3"><b>Thuế TNDN phát sinh phải nộp</b></td>
						<td class="align-c" rowspan="2"><b>Ghi chú</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>Mã số thuế</b></td>
						<td class="align-c"><b>Tên nhà thầu</b></td>
						<td class="align-c"><b>Tỷ lệ phân bổ</b></td>
						<td class="align-c"><b>Số thuế phải nộp bằng USD</b></td>
						<td class="align-c"><b>Số thuế phải nộp bằng VND</b></td>
						<td class="align-c"><b>Tỷ lệ phân bổ</b></td>
						<td class="align-c"><b>Số thuế phải nộp bằng USD</b></td>
						<td class="align-c"><b>Số thuế phải nộp bằng VND</b></td>
					</tr>
					<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
							<td class="align-c">(7)</td>
							<td class="align-c">(8)</td>
							<td class="align-c">(9)</td>
							<td class="align-c">(10)</td>
					</tr>
					<xsl:for-each select="$pl/NghiaVuThueNhaThau/ChiTietNghiaVuThueNhaThau">
						<tr>
							<td class="align-c"><xsl:value-of select="position()"/></td>
							<td class="align-c"><xsl:value-of select="maSoThue"/></td>
							<td class="align-l"><xsl:value-of select="tenNhaThau"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tyLePbTain)"/>%</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThueTainPnUsd)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThueTainPnVnd)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tyLePbTndn)"/>%</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThueTndnPnUsd)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThueTndnPnVnd)"/></td>
							<td class="align-l"><xsl:value-of select="ghiChu"/></td>
						</tr>
					</xsl:for-each>
					<tr>
							<td class="align-c" colspan="3"><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl/tongCongct4)"/>%</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl/tongCongct5)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl/tongCongct6)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl/tongCongct7)"/>%</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl/tongCongct8)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl/tongCongct9)"/></b></td>
							<td/>
					</tr>
				</table>
			</div>
		</div>
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>
					<xsl:call-template name="tkhaiFooter_TT89"/>
					<div>         <b><u><i>Ghi chú:</i></u></b></div>
					<div><i>         - Chỉ tiêu [05]: Tên người nộp thuế là tên người điều hành, doanh nghiệp liên doanh, công ty điều hành chung.</i></div>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</xsl:if>
		<!-- Kết thúc PLuc_01_PL_PSC -->
	</xsl:template>
</xsl:stylesheet>