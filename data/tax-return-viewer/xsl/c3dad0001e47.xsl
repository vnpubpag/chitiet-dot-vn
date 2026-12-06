<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" exclude-result-prefixes="xsl ihtkk xsi ixc exsl" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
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
	</xsl:template><xsl:template name="tkhaiHeader_04NNG_TNCN_TT89">
		<xsl:param name="mauTKhai"/><xsl:param name="moTaBieuMau"/><xsl:param name="ghuchuTK"/>
		<xsl:variable name="header" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc"><xsl:with-param name="mauTKhai_" select="$mauTKhai"/><xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/><xsl:with-param name="ttkthue_" select="$ttkthue"/><xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/></xsl:call-template>
				<tr><td class="align-c"><b>[01] Kỳ tính thuế:</b><xsl:if test="$kieuKy='D'"> Lần phát sinh <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></xsl:if></td></tr>
				<tr><td class="align-c"><xsl:choose><xsl:when test="$ttkthue/TKhaiThue/loaiTKhai='B'"><b>[02]</b> Lần đầu: [ ] <b>[03]</b> Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]</xsl:when><xsl:otherwise><b>[02]</b> Lần đầu: [X] <b>[03]</b> Bổ sung lần thứ: [ ]</xsl:otherwise></xsl:choose></td></tr>
			</table>
			<table class="ttinnnt_table" width="100%">
				<tr><td colspan="3"><b>[04]</b> Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></td></tr>
				<tr><td colspan="3"><b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td></tr>
				<tr><td colspan="3"><b>[06]</b> Số định danh cá nhân/Hộ chiếu: <xsl:value-of select="$header/ct06"/></td></tr>
				<tr><td colspan="2"><b>[07]</b> Ngày, tháng, năm sinh: <xsl:value-of select="ihtkk:stringDatetime($header/ct07,'dd/mm/yyyy')"/></td><td><b>[08]</b> Quốc tịch: <xsl:value-of select="$header/ct08_ten"/></td></tr>
				<tr><td colspan="2"><b>[09]</b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/></td><td><b>[10]</b> Email: <xsl:value-of select="$ttkthue/NNT/emailNNT"/></td></tr>
				<tr><td colspan="3"><b>[11]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế: <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/></td></tr>
				<tr><td colspan="3"><b>[12]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></td></tr>
				<tr><td colspan="3"><b>[13]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số: <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/> ngày: <xsl:value-of select="ihtkk:stringDatetime($ttkthue/DLyThue/ngayKyHDDLyThue,'dd/mm/yyyy')"/></td></tr>
				<tr><td colspan="3"><b>[14]</b> Tên tổ chức tại Việt Nam nơi cá nhân phát sinh hoạt động có thu nhập: <xsl:value-of select="$header/ct14"/></td></tr>
				<tr><td colspan="3"><b>[15]</b> Mã số thuế: <xsl:value-of select="$header/ct15"/></td></tr>
				<tr><td colspan="3"><b>[16]</b> Địa chỉ: <xsl:value-of select="$header/ct16"/></td></tr>
				<tr><td colspan="2"><b>[17]</b> Xã/Phường/Đặc khu: <xsl:value-of select="$header/ct17_tenXa"/></td><td><b>[18]</b> Tỉnh/Thành phố: <xsl:value-of select="$header/ct18_tenTinh"/></td></tr>
				<tr><td colspan="2"><b>[19]</b> Điện thoại: <xsl:value-of select="$header/ct19"/></td><td><b>[20]</b> Email: <xsl:value-of select="$header/ct20"/></td></tr>
			</table>
		</div>
	</xsl:template>
     <xsl:template name="tkhaiFooter_04NNG_TNCN_TT89">
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./.</span>
		<div class="footer_div"><table width="100%">
			<tr><td width="35%"><b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b></td><td width="65%" class="align-c"><i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i></td></tr>
			<tr><td>Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/>Chứng chỉ nghiệp vụ chuyên môn về thuế số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/></td><td class="align-c"><b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b><br/><i>(Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Xác nhận điện tử/Ký điện tử)</i><br/><br/><xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/></td></tr>
		</table></div>
	</xsl:template> 
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:call-template name="tkhaiHeader_04NNG_TNCN_TT89">
			<xsl:with-param name="mauTKhai" select="'04/NNG-TNCN'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với cá nhân trực tiếp khai thuế đối với thu nhập từ: kinh doanh của cá nhân không cư trú, đầu tư vốn, bản quyền, nhượng quyền thương mại, trúng thưởng, chuyển nhượng tên miền quốc gia Việt Nam “.vn”, chuyển nhượng kết quả giảm phát thải nhà kính, tín chỉ các bon, chuyển nhượng tài sản số)'"/>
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
							<b>Số tiền</b>
						</td>
					</tr>
					<xsl:call-template name="tieuDeNhom">
						<xsl:with-param name="stt" select="'I'"/>
						<xsl:with-param name="ten" select="'Thu nhập từ kinh doanh của cá nhân không cư trú'"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="1"/>
						<xsl:with-param name="ten" select="'Tổng thu nhập tính thuế thu nhập cá nhân'"/>
						<xsl:with-param name="ma" select="'21'"/>
						<xsl:with-param name="giaTri" select="$tkchinh/ThuNhapTuKinhDoanhKCT/ct21"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="2"/>
						<xsl:with-param name="ten" select="'Thuế suất thuế thu nhập cá nhân'"/>
						<xsl:with-param name="ma" select="'22'"/>
						<xsl:with-param name="giaTri" select="$tkchinh/ThuNhapTuKinhDoanhKCT/ct22"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="3"/>
						<xsl:with-param name="ten" select="'Tổng số thuế thu nhập cá nhân phải nộp [23]=[21]*[22]'"/>
						<xsl:with-param name="ma" select="'23'"/>
						<xsl:with-param name="giaTri" select="$tkchinh/ThuNhapTuKinhDoanhKCT/ct23"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="4"/>
						<xsl:with-param name="ten" select="'Tổng doanh thu chịu thuế giá trị gia tăng'"/>
						<xsl:with-param name="ma" select="'24'"/>
						<xsl:with-param name="giaTri" select="$tkchinh/ThuNhapTuKinhDoanhKCT/ct24"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="5"/>
						<xsl:with-param name="ten" select="'Thuế suất thuế giá trị gia tăng'"/>
						<xsl:with-param name="ma" select="'25'"/>
						<xsl:with-param name="giaTri" select="$tkchinh/ThuNhapTuKinhDoanhKCT/ct25"/>
					</xsl:call-template>
					<xsl:call-template name="dongChiTieu">
						<xsl:with-param name="stt" select="6"/>
						<xsl:with-param name="ten" select="'Tổng số thuế giá trị gia tăng phải nộp [26]=[24]*[25]'"/>
						<xsl:with-param name="ma" select="'26'"/>
						<xsl:with-param name="giaTri" select="$tkchinh/ThuNhapTuKinhDoanhKCT/ct26"/>
					</xsl:call-template>
					<xsl:call-template name="nhomBonChiTieu">
						<xsl:with-param name="stt" select="'II'"/>
						<xsl:with-param name="ten" select="'Thu nhập từ đầu tư vốn'"/>
						<xsl:with-param name="ma1" select="'27'"/>
						<xsl:with-param name="ma2" select="'28'"/>
						<xsl:with-param name="ma3" select="'29'"/>
						<xsl:with-param name="ma4" select="'30'"/>
						<xsl:with-param name="v1" select="$tkchinh/ThuNhapTuDauTuVon/ct27"/>
						<xsl:with-param name="v2" select="$tkchinh/ThuNhapTuDauTuVon/ct28"/>
						<xsl:with-param name="v3" select="$tkchinh/ThuNhapTuDauTuVon/ct29"/>
						<xsl:with-param name="v4" select="$tkchinh/ThuNhapTuDauTuVon/ct30"/>
					</xsl:call-template>
					<xsl:call-template name="nhomBonChiTieu">
						<xsl:with-param name="stt" select="'III'"/>
						<xsl:with-param name="ten" select="'Thu nhập từ bản quyền, nhượng quyền thương mại'"/>
						<xsl:with-param name="ma1" select="'31'"/>
						<xsl:with-param name="ma2" select="'32'"/>
						<xsl:with-param name="ma3" select="'33'"/>
						<xsl:with-param name="ma4" select="'34'"/>
						<xsl:with-param name="v1" select="$tkchinh/ThuNhapTuBanQuyen/ct31"/>
						<xsl:with-param name="v2" select="$tkchinh/ThuNhapTuBanQuyen/ct32"/>
						<xsl:with-param name="v3" select="$tkchinh/ThuNhapTuBanQuyen/ct33"/>
						<xsl:with-param name="v4" select="$tkchinh/ThuNhapTuBanQuyen/ct34"/>
					</xsl:call-template>
					<xsl:call-template name="nhomBonChiTieu">
						<xsl:with-param name="stt" select="'IV'"/>
						<xsl:with-param name="ten" select="'Thu nhập từ trúng thưởng'"/>
						<xsl:with-param name="ma1" select="'35'"/>
						<xsl:with-param name="ma2" select="'36'"/>
						<xsl:with-param name="ma3" select="'37'"/>
						<xsl:with-param name="ma4" select="'38'"/>
						<xsl:with-param name="v1" select="$tkchinh/ThuNhapTuTrungThuong/ct35"/>
						<xsl:with-param name="v2" select="$tkchinh/ThuNhapTuTrungThuong/ct36"/>
						<xsl:with-param name="v3" select="$tkchinh/ThuNhapTuTrungThuong/ct37"/>
						<xsl:with-param name="v4" select="$tkchinh/ThuNhapTuTrungThuong/ct38"/>
					</xsl:call-template>
					<xsl:call-template name="nhomBonChiTieu">
						<xsl:with-param name="stt" select="'V'"/>
						<xsl:with-param name="ten" select="'Thu nhập từ chuyển nhượng tên miền quốc gia Việt Nam “.vn”'"/>
						<xsl:with-param name="ma1" select="'39'"/>
						<xsl:with-param name="ma2" select="'40'"/>
						<xsl:with-param name="ma3" select="'41'"/>
						<xsl:with-param name="ma4" select="'42'"/>
						<xsl:with-param name="v1" select="$tkchinh/ThuNhapTuCnTenMienVn/ct39"/>
						<xsl:with-param name="v2" select="$tkchinh/ThuNhapTuCnTenMienVn/ct40"/>
						<xsl:with-param name="v3" select="$tkchinh/ThuNhapTuCnTenMienVn/ct41"/>
						<xsl:with-param name="v4" select="$tkchinh/ThuNhapTuCnTenMienVn/ct42"/>
					</xsl:call-template>
					<xsl:call-template name="nhomBonChiTieu">
						<xsl:with-param name="stt" select="'VI'"/>
						<xsl:with-param name="ten" select="'Thu nhập từ chuyển nhượng kết quả giảm phát thải nhà kính, tín chỉ các bon'"/>
						<xsl:with-param name="ma1" select="'43'"/>
						<xsl:with-param name="ma2" select="'44'"/>
						<xsl:with-param name="ma3" select="'45'"/>
						<xsl:with-param name="ma4" select="'46'"/>
						<xsl:with-param name="v1" select="$tkchinh/ThuNhapTuGiamPhatThai/ct43"/>
						<xsl:with-param name="v2" select="$tkchinh/ThuNhapTuGiamPhatThai/ct44"/>
						<xsl:with-param name="v3" select="$tkchinh/ThuNhapTuGiamPhatThai/ct45"/>
						<xsl:with-param name="v4" select="$tkchinh/ThuNhapTuGiamPhatThai/ct46"/>
					</xsl:call-template>
					<xsl:call-template name="nhomBonChiTieu">
						<xsl:with-param name="stt" select="'VII'"/>
						<xsl:with-param name="ten" select="'Thu nhập từ chuyển nhượng tài sản số'"/>
						<xsl:with-param name="ma1" select="'47'"/>
						<xsl:with-param name="ma2" select="'48'"/>
						<xsl:with-param name="ma3" select="'49'"/>
						<xsl:with-param name="ma4" select="'50'"/>
						<xsl:with-param name="v1" select="$tkchinh/ThuNhapTuCnTaiSanSo/ct47"/>
						<xsl:with-param name="v2" select="$tkchinh/ThuNhapTuCnTaiSanSo/ct48"/>
						<xsl:with-param name="v3" select="$tkchinh/ThuNhapTuCnTaiSanSo/ct49"/>
						<xsl:with-param name="v4" select="$tkchinh/ThuNhapTuCnTaiSanSo/ct50"/>
					</xsl:call-template>
				</table>
			</div>
		</div>
		<xsl:call-template name="tkhaiFooter_04NNG_TNCN_TT89"/>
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
			<td colspan="3">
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
		<xsl:param name="giaTri"/>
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
				<xsl:value-of select="ihtkk:formatNumber($giaTri)"/>
			</td>
		</tr>
	</xsl:template>
	<xsl:template name="nhomBonChiTieu">
		<xsl:param name="stt"/>
		<xsl:param name="ten"/>
		<xsl:param name="ma1"/>
		<xsl:param name="ma2"/>
		<xsl:param name="ma3"/>
		<xsl:param name="ma4"/>
		<xsl:param name="v1"/>
		<xsl:param name="v2"/>
		<xsl:param name="v3"/>
		<xsl:param name="v4"/>
		<xsl:call-template name="tieuDeNhom">
			<xsl:with-param name="stt" select="$stt"/>
			<xsl:with-param name="ten" select="$ten"/>
		</xsl:call-template>
		<xsl:call-template name="dongChiTieu">
			<xsl:with-param name="stt" select="1"/>
			<xsl:with-param name="ten" select="'Tổng thu nhập chịu thuế thu nhập cá nhân'"/>
			<xsl:with-param name="ma" select="$ma1"/>
			<xsl:with-param name="giaTri" select="$v1"/>
		</xsl:call-template>
		<xsl:call-template name="dongChiTieu">
			<xsl:with-param name="stt" select="2"/>
			<xsl:with-param name="ten" select="'Tổng số thuế thu nhập cá nhân phải nộp'"/>
			<xsl:with-param name="ma" select="$ma2"/>
			<xsl:with-param name="giaTri" select="$v2"/>
		</xsl:call-template>
		<xsl:call-template name="dongChiTieu">
			<xsl:with-param name="stt" select="3"/>
			<xsl:with-param name="ten" select="'Tổng số thuế thu nhập cá nhân đã nộp ở nước ngoài'"/>
			<xsl:with-param name="ma" select="$ma3"/>
			<xsl:with-param name="giaTri" select="$v3"/>
		</xsl:call-template>
		<xsl:call-template name="dongChiTieu">
			<xsl:with-param name="stt" select="4"/>
			<xsl:with-param name="ten" select="concat('Số thuế còn phải nộp [',$ma4,']=[',$ma2,']-[',$ma3,']')"/>
			<xsl:with-param name="ma" select="$ma4"/>
			<xsl:with-param name="giaTri" select="$v4"/>
		</xsl:call-template>
	</xsl:template>
</xsl:stylesheet>