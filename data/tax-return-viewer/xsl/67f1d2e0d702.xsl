<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:lxslt="http://xml.apache.org/xslt" xmlns:msxsl="urn:schemas-microsoft-com:xslt" xmlns:result="http://www.example.com/results" extension-element-prefixes="result xsl xsi ihtkk" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_01XSBHDCMG_CNKD_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>[01] Kỳ tính thuế:</b>
						<xsl:if test="$kieuKy='M'"> [01a] <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
						</xsl:if>
						<xsl:if test="$kieuKy='Q'"> [01b] <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
						</xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:choose>
							<xsl:when test="$ttkthue/TKhaiThue/loaiTKhai='B'">
								<b>[02]</b> Lần đầu: [ ] <b>[03]</b> Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]</xsl:when>
							<xsl:otherwise>
								<b>[02]</b> Lần đầu: [X] <b>[03]</b> Bổ sung lần thứ: [ ]</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td>
						<b>[04]</b> Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[06]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[07]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[08]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số: <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/> ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/DLyThue/ngayKyHDDLyThue,'dd/mm/yyyy')"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
     <xsl:template name="chuKy_01XSBHDCMG_TT89">
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.</span>
		<div class="footer_div"><table width="100%">
			<tr><td width="35%"><b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b></td><td width="65%" class="align-c"><i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i></td></tr>
			<tr><td>Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/>Chứng chỉ nghiệp vụ chuyên môn về thuế số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/></td><td class="align-c"><b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b><br/><i>(Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i><br/><br/><xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/></td></tr>
		</table></div>
	</xsl:template><xsl:template name="tkhaiFooter_01XSBHDCMG_CNKD_TT89">
		<xsl:call-template name="chuKy_01XSBHDCMG_TT89"/>
		<div class="footer_div"><div><b><u>Ghi chú:</u></b></div><div><i>- Chỉ tiêu [10], [15], [22], [27]: Doanh thu tính thuế TNCN là phần doanh thu tổ chức trả trong năm cho cá nhân vượt trên mức 1 tỷ đồng.</i></div></div>
	</xsl:template> 
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="soPSinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/SoPSinhTKy"/>
		<xsl:variable name="soLuyKe" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/SoLuyKe"/>
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:call-template name="tkhaiHeader_01XSBHDCMG_CNKD_TT89">
			<xsl:with-param name="mauTKhai" select="'01/XSBHDCMG-CNKD'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với tổ chức khấu trừ thuế, khai thay, nộp thay thuế đối với hoạt động đại lý bán đúng giá bảo hiểm, xổ số, bán hàng đa cấp, hoạt động môi giới; doanh nghiệp bảo hiểm trả phí tích lũy bảo hiểm nhân thọ, bảo hiểm không bắt buộc khác)'"/>
		</xsl:call-template>
		<div class="ndungtkhai_div">
			<div class="content">
				<div class="align-r">
					<i>Đơn vị tiền: Đồng Việt Nam</i>
				</div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c">
							<b>STT</b>
						</td>
						<td class="align-c">
							<b>Chỉ tiêu</b>
						</td>
						<td class="align-c">
							<b>Mã chỉ tiêu</b>
						</td>
						<td class="align-c">
							<b>Số phát sinh trong kỳ</b>
						</td>
						<td class="align-c">
							<b>Số lũy kế</b>
						</td>
					</tr>
					<xsl:call-template name="tieuDeNhom">
						<xsl:with-param name="stt" select="'I'"/>
						<xsl:with-param name="ten" select="'Doanh thu từ hoạt động đại lý xổ số'"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="1"/>
						<xsl:with-param name="ten" select="'Tổng doanh thu trả trong kỳ'"/>
						<xsl:with-param name="ma" select="'09'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct09"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct09"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="2"/>
						<xsl:with-param name="ten" select="'Tổng doanh thu tính thuế TNCN'"/>
						<xsl:with-param name="ma" select="'10'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct10"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct10"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="3"/>
						<xsl:with-param name="ten" select="'Tổng số thuế thu TNCN đã khấu trừ'"/>
						<xsl:with-param name="ma" select="'11'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct11"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct11"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="4"/>
						<xsl:with-param name="ten" select="'Tổng doanh thu tính thuế GTGT'"/>
						<xsl:with-param name="ma" select="'12'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct12"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct12"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="5"/>
						<xsl:with-param name="ten" select="'Tổng số thuế giá trị gia tăng phải nộp'"/>
						<xsl:with-param name="ma" select="'13'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct13"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct13"/>
					</xsl:call-template>
					<xsl:call-template name="tieuDeNhom">
						<xsl:with-param name="stt" select="'II'"/>
						<xsl:with-param name="ten" select="'Doanh thu từ hoạt động đại lý bảo hiểm'"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="1"/>
						<xsl:with-param name="ten" select="'Tổng doanh thu trả trong kỳ'"/>
						<xsl:with-param name="ma" select="'14'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct14"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct14"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="2"/>
						<xsl:with-param name="ten" select="'Tổng doanh thu tính thuế TNCN'"/>
						<xsl:with-param name="ma" select="'15'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct15"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct15"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="3"/>
						<xsl:with-param name="ten" select="'Tổng doanh thu tính thuế GTGT'"/>
						<xsl:with-param name="ma" select="'16'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct16"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct16"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="4"/>
						<xsl:with-param name="ten" select="'Tổng số thuế TNCN đã khấu trừ'"/>
						<xsl:with-param name="ma" select="'17'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct17"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct17"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="5"/>
						<xsl:with-param name="ten" select="'Tổng số thuế giá trị gia tăng phải nộp'"/>
						<xsl:with-param name="ma" select="'18'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct18"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct18"/>
					</xsl:call-template>
					<xsl:call-template name="tieuDeNhom">
						<xsl:with-param name="stt" select="'III'"/>
						<xsl:with-param name="ten" select="'Thu nhập từ tiền phí tích lũy bảo hiểm nhân thọ, bảo hiểm không bắt buộc khác'"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="1"/>
						<xsl:with-param name="ten" select="'Tổng thu nhập trả trong kỳ'"/>
						<xsl:with-param name="ma" select="'19'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct19"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct19"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="2"/>
						<xsl:with-param name="ten" select="'Tổng số thuế TNCN đã khấu trừ'"/>
						<xsl:with-param name="ma" select="'20'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct20"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct20"/>
					</xsl:call-template>
					<xsl:call-template name="tieuDeNhom">
						<xsl:with-param name="stt" select="'IV'"/>
						<xsl:with-param name="ten" select="'Doanh thu từ hoạt động bán hàng đa cấp'"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="1"/>
						<xsl:with-param name="ten" select="'Tổng doanh thu trả trong kỳ'"/>
						<xsl:with-param name="ma" select="'21'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct21"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct21"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="2"/>
						<xsl:with-param name="ten" select="'Tổng doanh thu tính thuế TNCN'"/>
						<xsl:with-param name="ma" select="'22'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct22"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct22"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="3"/>
						<xsl:with-param name="ten" select="'Tổng số thuế TNCN đã khấu trừ'"/>
						<xsl:with-param name="ma" select="'23'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct23"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct23"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="4"/>
						<xsl:with-param name="ten" select="'Tổng doanh thu tính thuế GTGT'"/>
						<xsl:with-param name="ma" select="'24'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct24"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct24"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="5"/>
						<xsl:with-param name="ten" select="'Tổng số thuế giá trị gia tăng phải nộp'"/>
						<xsl:with-param name="ma" select="'25'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct25"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct25"/>
					</xsl:call-template>
					<xsl:call-template name="tieuDeNhom">
						<xsl:with-param name="stt" select="'V'"/>
						<xsl:with-param name="ten" select="'Doanh thu từ hoạt động môi giới'"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="1"/>
						<xsl:with-param name="ten" select="'Tổng doanh thu trả trong kỳ'"/>
						<xsl:with-param name="ma" select="'26'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct26"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct26"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="2"/>
						<xsl:with-param name="ten" select="'Tổng doanh thu tính thuế TNCN'"/>
						<xsl:with-param name="ma" select="'27'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct27"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct27"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="3"/>
						<xsl:with-param name="ten" select="'Tổng số thuế TNCN đã khấu trừ'"/>
						<xsl:with-param name="ma" select="'28'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct28"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct28"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="4"/>
						<xsl:with-param name="ten" select="'Tổng doanh thu tính thuế GTGT'"/>
						<xsl:with-param name="ma" select="'29'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct29"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct29"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="5"/>
						<xsl:with-param name="ten" select="'Tổng số thuế giá trị gia tăng phải nộp'"/>
						<xsl:with-param name="ma" select="'30'"/>
						<xsl:with-param name="ps" select="$soPSinh/ct30"/>
						<xsl:with-param name="lk" select="$soLuyKe/ct30"/>
					</xsl:call-template>
				</table>
			</div>
		</div>
		<xsl:call-template name="tkhaiFooter_01XSBHDCMG_CNKD_TT89"/>
		<table style="page-break-inside:avoid;width:100%">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>
	<xsl:template name="tieuDeNhom">
		<xsl:param name="stt"/>
		<xsl:param name="ten"/>
		<tr>
			<td class="align-c">
				<b>
					<xsl:value-of select="$stt"/>
				</b>
			</td>
			<td colspan="4">
				<b>
					<xsl:value-of select="$ten"/>
				</b>
			</td>
		</tr>
	</xsl:template>
	<xsl:template name="dongChiTieu">
		<xsl:param name="stt"/>
		<xsl:param name="ten"/>
		<xsl:param name="ma"/>
		<xsl:param name="ps"/>
		<xsl:param name="lk"/>
		<tr>
			<td class="align-c">
				<xsl:value-of select="$stt"/>
			</td>
			<td>
				<xsl:value-of select="$ten"/>
			</td>
			<td class="align-c">
				<b>[<xsl:value-of select="$ma"/>]</b>
			</td>
			<td class="align-r">
				<xsl:value-of select="ihtkk:formatNumber($ps)"/>
			</td>
			<td class="align-r">
				<xsl:value-of select="ihtkk:formatNumber($lk)"/>
			</td>
		</tr>
	</xsl:template>
</xsl:stylesheet>