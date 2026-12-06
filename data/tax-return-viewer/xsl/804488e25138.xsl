<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/>
<xsl:template name="tkhaiFooter_01TK_VSP_TT89">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="40%"/>
				<td width="10%"/>
				<td width="50%" class="align-c">
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
			</tr>
			<tr>
				<td class="align-c">
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ<br/>LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td/>
				<td class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
				</td>
			</tr>
			<tr>
				<td>
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td/>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<i>(Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td/>
				<td/>
				<td class="align-c"/>
			</tr>
			<tr>
				
				<td/>
				<td/>
				<td colspan="1" class="align-c">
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
	<xsl:variable name="moTaBieuMau" select="''"/>
		<!-- Phụ lục PLuc_03_PL_DK -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_PL_DK">
		<xsl:variable name="pl" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_PL_DK"/>
		<xsl:call-template name="tkhaiHeader-03PL_DK_tt89">
			<xsl:with-param name="mauTKhai" select="'03/PL-DK'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="tenPL" select="'HỖ TRỢ THEO DÕI SỐ TIỀN THUẾ/KHOẢN THU KHÁC NỘP THỪA THEO QUYẾT TOÁN KỲ TRƯỚC CHUYỂN SANG'"/>
			<xsl:with-param name="ghiChuPL" select="''"/>
			<xsl:with-param name="ghuchuTK" select="' '"/>
		</xsl:call-template>
		<br/>
		<div class="align-r"><i>Đơn vị: USD</i></div>
		<div class="ndungtkhai_div">
			<div class="content">
				<table class="tkhai_table">
					<tr>
							<td class="align-c"><b>Tên chỉ tiêu</b></td>
							<td class="align-c"><b>Mã chỉ tiêu</b></td>
							<td class="align-c"><b>Kỳ quyết toán</b></td>
							<td class="align-c"><b>Mã ID khoản nộp của tờ khai quyết toán kỳ trước</b></td>
							<td class="align-c"><b>Số thuế nộp thừa kê khai trên tờ khai quyết toán kỳ trước</b></td>
							<td class="align-c"><b>Số thuế nộp thừa luỹ kế đã bù trừ của kỳ trước</b></td>
							<td class="align-c"><b>Số thuế nộp thừa kỳ này đã bù trừ</b></td>
							<td class="align-c"><b>Số thuế nộp thừa lũy kế đã bù trừ đến kỳ này</b></td>
							<td class="align-c"><b>Số thuế nộp thừa còn lại chuyển kỳ sau</b></td>
					</tr>
					<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
							<td class="align-c">(7)</td>
							<td class="align-c">(8)=(6)+(7)</td>
							<td class="align-c">(9)=(5)-(8)</td>
					</tr>
					<xsl:for-each select="$pl/KhoanNopThua/ChiTietKhoanNopThua">
						<tr>
							<td class="align-l"><xsl:value-of select="tenChiTieu"/></td>
							<td class="align-c"><xsl:value-of select="maChiTieu"/></td>
							<td class="align-c"><xsl:value-of select="kyQuyetToan"/></td>
							<td class="align-c"><xsl:value-of select="idKhoanNop"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThueNopThuaQt)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThueNopThuaLk)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThueNopThuaChuyenKn)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThueNopThuaLuyKe)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThueNopThuaConLai)"/></td>
						</tr>
					</xsl:for-each>
				</table>
				<xsl:call-template name="tkhaiFooter_01TK_VSP_TT89"/>
					<br/>
			</div>
		</div>
		<div id="sigDiv"/>
		</xsl:if>
		<!-- Kết thúc PLuc_03_PL_DK -->
	</xsl:template>
</xsl:stylesheet>