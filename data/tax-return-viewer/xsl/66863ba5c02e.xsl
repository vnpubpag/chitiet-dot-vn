<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:lxslt="http://xml.apache.org/xslt" xmlns:msxsl="urn:schemas-microsoft-com:xslt" xmlns:result="http://www.example.com/results" extension-element-prefixes="result xsl xsi ihtkk" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_PL_CANHAN_TTS_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_CANHAN_TTS"/>
		<div class="header_div">
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td style="width:77%;text-align:center">
						<b>PHỤ LỤC</b><br/><b>BẢNG KÊ CHI TIẾT CÁ NHÂN CHO THUÊ BẤT ĐỘNG SẢN</b><br/>
						(Kèm theo Tờ khai 01/TCKT áp dụng đối với tổ chức khai thuế thay, nộp thuế thay cho cá nhân cho thuê bất động sản)
					</td>
					<td style="width:23%;vertical-align:top" rowspan="6">
						<div class="bieu_mau_div">Mẫu số: <b><xsl:value-of select="$mauTKhai"/></b><br/><span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span></div>
					</td>
				</tr>
				<tr><td><b>[01]</b> Tổ chức khai thuế thay, nộp thuế thay theo pháp luật quản lý thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></td></tr>
				<tr><td><b>[02]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td></tr>
				<tr><td><b>[03]</b> Địa chỉ nơi có bất động sản cho thuê: <xsl:value-of select="$pl01/DiaChi_BDS/ct03_diaChi"/></td></tr>
				<tr><td><b>[03.1]</b> Xã/phường/đặc khu: <xsl:value-of select="$pl01/DiaChi_BDS/ct03_1_ten_xa"/></td></tr>
				<tr><td><b>[03.2]</b> Tỉnh/TP: <xsl:value-of select="$pl01/DiaChi_BDS/ct03_2_ten_tinh"/></td></tr>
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
	</xsl:template><xsl:template name="tkhaiFooter_PL_01TCKT_BDS_TT89">
		<xsl:call-template name="chuKy_PL_01TCKT_TT89"/>
		<div class="footer_div">
			<div><b><u>Ghi chú:</u></b></div>
			<div><i>- Chỉ tiêu [09]: Trường hợp cá nhân có nhiều bất động sản cho thuê ở các địa điểm khác nhau và có quy định bên đi thuê khai thay, nộp thay thuế, khi lựa chọn hợp đồng cho thuê bất động sản để áp dụng mức được trừ khi tính thuế thu nhập cá nhân, cá nhân cho thuê bất động sản và bên thuê phải quy định rõ trong hợp đồng cho thuê bất động sản nội dung khai thay, nộp thay thuế và số tiền được trừ khi tính thuế thu nhập cá nhân. Trường hợp hợp đồng cho thuê bất động sản có quy định khai thay, nộp thay nhưng chưa trừ đủ 01 tỷ đồng thì cá nhân được tiếp tục lựa chọn các hợp đồng cho thuê bất động sản khác để tiếp tục được trừ cho đến khi trừ đủ 01 tỷ đồng.</i></div>
			<div><i>- Trường hợp tổ chức khai thuế thay, nộp thuế thay cho nhiều bất động sản cho thuê thì lập tờ khai theo từng địa bàn xã/phường/đặc khu nơi có bất động sản cho thuê.</i></div>
		</div>
	</xsl:template>

	<xsl:template match="/">
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_CANHAN_TTS"/>
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>

		<xsl:if test="$pl01">
			<xsl:call-template name="tkhaiHeader_PL_CANHAN_TTS_TT89">
				<xsl:with-param name="mauTKhai" select="'02/BK-KTBĐS'"/>
				<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			</xsl:call-template>

			<div class="ndungtkhai_div">
				<div class="content">
					<div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Họ tên bên cho thuê bất động sản</b></td>
							<td class="align-c"><b>Mã số thuế/Số định danh cá nhân của bên cho thuê bất động sản</b></td>
							<td class="align-c"><b>Địa chỉ bất động sản cho thuê (Số nhà, đường phố/xóm/ấp/thôn)</b></td>
							<td class="align-c"><b>Tổng doanh thu phát sinh trong kỳ</b></td>
							<td class="align-c"><b>Doanh thu được trừ để xác định doanh thu tính thuế</b></td>
							<td class="align-c"><b>Cá nhân thuộc diện không phải nộp thuế</b></td>
							<td class="align-c"><b>Số thuế GTGT phải nộp</b></td>
							<td class="align-c"><b>Số thuế TNCN phải nộp</b></td>
						</tr>
						<tr>
							<td class="align-c">[04]</td>
							<td class="align-c">[05]</td>
							<td class="align-c">[06]</td>
							<td class="align-c">[07]</td>
							<td class="align-c">[08]</td>
							<td class="align-c">[09]</td>
							<td class="align-c">[10]</td>
							<td class="align-c">[11]=[08]x5%</td>
							<td class="align-c">[12]=([08]-[09])x5%</td>
						</tr>
						<xsl:for-each select="$pl01/CTietBKeCNTTS">
							<tr>
								<td class="align-c"><xsl:value-of select="position()"/></td>
								<td><xsl:value-of select="ct05"/></td>
								<td class="align-c"><xsl:value-of select="ct06"/></td>
								<td><xsl:value-of select="ct07_diaChi"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct08)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct09)"/></td>
								<td class="align-c">[<xsl:if test="ct10='true' or ct10='1'">X</xsl:if>]</td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
							</tr>
						</xsl:for-each>
						<tr>
							<td colspan="4" class="align-c"><b>TỔNG CỘNG</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/tong_doanhThu)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/tong_duocTru)"/></b></td>
							<td/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/tong_thueGTGT)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/tong_thueTNCN)"/></b></td>
						</tr>
					</table>
				</div>
			</div>
			<xsl:call-template name="tkhaiFooter_PL_01TCKT_BDS_TT89"/>
		</xsl:if>
		<table style="page-break-inside: avoid;"><tr><td><div id="sigDiv"/></td></tr></table>
	</xsl:template>
</xsl:stylesheet>