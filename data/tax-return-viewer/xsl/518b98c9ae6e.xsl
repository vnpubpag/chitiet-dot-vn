<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:lxslt="http://xml.apache.org/xslt" xmlns:msxsl="urn:schemas-microsoft-com:xslt" xmlns:result="http://www.example.com/results" extension-element-prefixes="result xsl xsi ihtkk" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_PL_HKD_CNKD_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<div class="header_div">
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td style="width:77%;text-align:center">
						<b>PHỤ LỤC</b><br/><b>BẢNG KÊ CHI TIẾT HỘ KINH DOANH, CÁ NHÂN KINH DOANH</b><br/>
						(Kèm theo Tờ khai 01/TCKT áp dụng đối với tổ chức khai thuế thay, nộp thuế thay cho cá nhân hợp tác kinh doanh với tổ chức)
					</td>
					<td style="width:23%;vertical-align:top" rowspan="3">
						<div class="bieu_mau_div">Mẫu số: <b><xsl:value-of select="$mauTKhai"/></b><br/><span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span></div>
					</td>
				</tr>
				<tr><td><b>[01]</b> Tổ chức khai thuế thay, nộp thuế thay theo pháp luật quản lý thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></td></tr>
				<tr><td><b>[02]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td></tr>
			</table>
		</div>
	</xsl:template>
	<xsl:template name="chuKy_PL_01TCKT_TT89">
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.</span>
		<div class="footer_div">
			<table>
				<tr>
					<td width="25%"><br/><b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b></td>
					<td width="30%"/>
					<td width="35%" class="align-c"><br/><i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i></td>
				</tr>
				<tr>
					<td width="25%">Họ và tên:<br/><br/>Chứng chỉ nghiệp vụ chuyên môn về thuế số:</td>
					<td width="30%"><xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/><br/><xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/></td>
					<td width="35%" class="align-c"><xsl:if test="$kskthue/TKhaiThue/ngayKy"><b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b><br/><i>(Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i></xsl:if></td>
				</tr>
				<tr><td width="25%"/><td width="30%"/><td width="35%" class="align-c"><br/><br/><xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/></td></tr>
			</table>
		</div>
	</xsl:template><xsl:template name="tkhaiFooter_PL_01TCKT_HKD_TT89">
		<xsl:call-template name="chuKy_PL_01TCKT_TT89"/>
		<div class="footer_div">
			<div><b><u>Ghi chú:</u></b></div>
			<div><i>- Chỉ tiêu [06]: (1) Phân phối, cung cấp hàng hóa, (2) Dịch vụ, xây dựng không bao thầu nguyên vật liệu, (3) Hoạt động cho thuê tài sản trừ bất động sản, (4) Sản xuất, vận tải, dịch vụ có gắn với hàng hóa, xây dựng có bao thầu nguyên vật liệu, (5) Hoạt động cung cấp sản phẩm nội dung thông tin số về giải trí, trò chơi điện tử, phim số, ảnh số, nhạc số, quảng cáo số, (6) Hoạt động kinh doanh khác.</i></div>
			<div><i>- Chỉ tiêu [08]: Doanh thu tính thuế là phần doanh thu tổ chức trả trong năm cho cá nhân vượt trên mức 1 tỷ đồng.</i></div>
		</div>
	</xsl:template>

	<xsl:template match="/">
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_HKD_CNKD"/>
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>

		<xsl:if test="$pl01">
			<xsl:call-template name="tkhaiHeader_PL_HKD_CNKD_TT89">
				<xsl:with-param name="mauTKhai" select="'01/BK-KTHTKD'"/>
				<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			</xsl:call-template>

			<div class="ndungtkhai_div">
				<div class="content">
					<div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Họ và tên hộ kinh doanh, cá nhân kinh doanh</b></td>
							<td class="align-c"><b>Mã số thuế/Số định danh cá nhân của hộ kinh doanh, cá nhân kinh doanh</b></td>
							<td class="align-c"><b>Nhóm ngành nghề</b></td>
							<td class="align-c"><b>Doanh thu trả trong kỳ</b></td>
							<td class="align-c"><b>Doanh thu tính thuế TNCN</b></td>
							<td class="align-c"><b>Số thuế TNCN phải nộp</b></td>
						</tr>
						<tr>
							<td class="align-c">[03]</td>
							<td class="align-c">[04]</td>
							<td class="align-c">[05]</td>
							<td class="align-c">[06]</td>
							<td class="align-c">[07]</td>
							<td class="align-c">[08]</td>
							<td class="align-c">[09]</td>
						</tr>
						<xsl:for-each select="$pl01/CTietBKeHKD_CNKD">
							<tr>
								<td class="align-c"><xsl:value-of select="position()"/></td>
								<td><xsl:value-of select="ct04"/></td>
								<td class="align-c"><xsl:value-of select="ct05"/></td>
								<td><xsl:value-of select="ct06_ten"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct07)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct08)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct09)"/></td>
							</tr>
						</xsl:for-each>
						<tr>
							<td colspan="3" class="align-c"><b>Tổng cộng</b></td>
							<td class="align-c">[10]</td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/ct11)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/ct12)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/ct13)"/></b></td>
						</tr>
					</table>
				</div>
			</div>
			<xsl:call-template name="tkhaiFooter_PL_01TCKT_HKD_TT89"/>
		</xsl:if>
		<table style="page-break-inside: avoid;"><tr><td><div id="sigDiv"/></td></tr></table>
	</xsl:template>
</xsl:stylesheet>