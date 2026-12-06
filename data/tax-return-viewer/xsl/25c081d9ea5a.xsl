<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" exclude-result-prefixes="xsl ihtkk xsi ixc exsl" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguPhuLuc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="tenPL_"/>
		<xsl:param name="ghiChuPL_"/>
		<tr>
			<td class="align-c" colspan="3" style="width:80%">
				<b>PHỤ LỤC</b>
			</td>
			<td style="width:15%" rowSpan="2">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>(<i>
							<xsl:value-of select="$moTaBieuMau_"/>
						</i>)
                    </div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="bketitle" colspan="3">
				<b>
					<xsl:value-of select="$tenPL_"/>
				</b>
			</td>
		</tr>
		<tr>
			<td class="align-c" colspan="3">
				<i>
					<xsl:value-of select="$ghiChuPL_"/>
				</i>
			</td>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_PL01_BK_XSBHDCMG_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguPhuLuc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="tenPL_" select="'BẢNG KÊ CHI TIẾT CÁ NHÂN CÓ PHÁT SINH DOANH THU'"/>
					<xsl:with-param name="ghiChuPL_" select="'(Kèm theo Tờ khai 01/XSBHDCMG-CNKD kê khai vào hồ sơ khai thuế của kỳ tháng/quý cuối cùng trong năm tính thuế)'"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: Năm <xsl:choose>
							<xsl:when test="$kieuKy='Y'">
								<xsl:value-of select="$kyKKhai"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="substring-after(substring-after($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'/'),'/')"/>
							</xsl:otherwise>
						</xsl:choose>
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
	</xsl:template><xsl:template name="tkhaiFooter_PL01_BK_XSBHDCMG_TT89"><xsl:call-template name="chuKy_01XSBHDCMG_TT89"/></xsl:template>

	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_XSBHDCMG"/>
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:if test="$pl01">
			<xsl:call-template name="tkhaiHeader_PL01_BK_XSBHDCMG_TT89">
				<xsl:with-param name="mauTKhai" select="'01/BK-XSBHDCMG'"/>
				<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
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
								<b>Họ tên cá nhân</b>
							</td>
							<td class="align-c">
								<b>Mã số thuế/Số định danh cá nhân</b>
							</td>
							<td class="align-c">
								<b>Doanh thu trong năm</b>
							</td>
							<td class="align-c">
								<b>Doanh thu tính thuế TNCN (chỉ áp dụng cho mục I, II, IV, V)</b>
							</td>
							<td class="align-c">
								<b>Số thuế TNCN đã khấu trừ trong năm</b>
							</td>
							<td class="align-c">
								<b>Doanh thu tính thuế GTGT (chỉ áp dụng cho mục I, II, IV, V)</b>
							</td>
							<td class="align-c">
								<b>Số thuế GTGT phải nộp trong năm (chỉ áp dụng cho mục I, II, IV, V)</b>
							</td>
						</tr>
						<tr>
							<td class="align-c">[06]</td>
							<td class="align-c">[07]</td>
							<td class="align-c">[08]</td>
							<td class="align-c">[09]</td>
							<td class="align-c">[10]</td>
							<td class="align-c">[11]</td>
							<td class="align-c">[12]</td>
							<td class="align-c">[13]</td>
						</tr>
						<xsl:call-template name="nhomPhuLuc">
							<xsl:with-param name="so" select="'I'"/>
							<xsl:with-param name="ten" select="'Hoạt động đại lý xổ số'"/>
							<xsl:with-param name="ds" select="$pl01/XoSo/CTietXoSo"/>
							<xsl:with-param name="hauTo" select="'1'"/>
							<xsl:with-param name="t09" select="$pl01/XoSo/ct09_1"/>
							<xsl:with-param name="t10" select="$pl01/XoSo/ct10_1"/>
							<xsl:with-param name="t11" select="$pl01/XoSo/ct11_1"/>
							<xsl:with-param name="t12" select="$pl01/XoSo/ct12_1"/>
							<xsl:with-param name="t13" select="$pl01/XoSo/ct13_1"/>
							<xsl:with-param name="coThueGTGT" select="1"/>
						</xsl:call-template>
						<xsl:call-template name="nhomPhuLuc">
							<xsl:with-param name="so" select="'II'"/>
							<xsl:with-param name="ten" select="'Hoạt động đại lý bảo hiểm'"/>
							<xsl:with-param name="ds" select="$pl01/BaoHiem/CTietBaoHiem"/>
							<xsl:with-param name="hauTo" select="'2'"/>
							<xsl:with-param name="t09" select="$pl01/BaoHiem/ct09_2"/>
							<xsl:with-param name="t10" select="$pl01/BaoHiem/ct10_2"/>
							<xsl:with-param name="t11" select="$pl01/BaoHiem/ct11_2"/>
							<xsl:with-param name="t12" select="$pl01/BaoHiem/ct12_2"/>
							<xsl:with-param name="t13" select="$pl01/BaoHiem/ct13_2"/>
							<xsl:with-param name="coThueGTGT" select="1"/>
						</xsl:call-template>
						<xsl:call-template name="nhomPhuLuc">
							<xsl:with-param name="so" select="'III'"/>
							<xsl:with-param name="ten" select="'Tiền phí tích lũy bảo hiểm nhân thọ, bảo hiểm không bắt buộc khác'"/>
							<xsl:with-param name="ds" select="$pl01/BHiemNThoBHiemKhongBatBuoc/CTietBaoHiem"/>
							<xsl:with-param name="hauTo" select="'3'"/>
							<xsl:with-param name="t09" select="$pl01/BHiemNThoBHiemKhongBatBuoc/ct09_3"/>
							<xsl:with-param name="t11" select="$pl01/BHiemNThoBHiemKhongBatBuoc/ct11_3"/>
							<xsl:with-param name="coThueGTGT" select="0"/>
						</xsl:call-template>
						<xsl:call-template name="nhomPhuLuc">
							<xsl:with-param name="so" select="'IV'"/>
							<xsl:with-param name="ten" select="'Hoạt động bán hàng đa cấp'"/>
							<xsl:with-param name="ds" select="$pl01/BanHangDC/CTietBanHangDC"/>
							<xsl:with-param name="hauTo" select="'4'"/>
							<xsl:with-param name="t09" select="$pl01/BanHangDC/ct09_4"/>
							<xsl:with-param name="t10" select="$pl01/BanHangDC/ct10_4"/>
							<xsl:with-param name="t11" select="$pl01/BanHangDC/ct11_4"/>
							<xsl:with-param name="t12" select="$pl01/BanHangDC/ct12_4"/>
							<xsl:with-param name="t13" select="$pl01/BanHangDC/ct13_4"/>
							<xsl:with-param name="coThueGTGT" select="1"/>
						</xsl:call-template>
						<xsl:call-template name="nhomPhuLuc">
							<xsl:with-param name="so" select="'V'"/>
							<xsl:with-param name="ten" select="'Hoạt động môi giới'"/>
							<xsl:with-param name="ds" select="$pl01/HoatDongMG/CTietHoatDongMG"/>
							<xsl:with-param name="hauTo" select="'5'"/>
							<xsl:with-param name="t09" select="$pl01/HoatDongMG/ct09_5"/>
							<xsl:with-param name="t10" select="$pl01/HoatDongMG/ct10_5"/>
							<xsl:with-param name="t11" select="$pl01/HoatDongMG/ct11_5"/>
							<xsl:with-param name="t12" select="$pl01/HoatDongMG/ct12_5"/>
							<xsl:with-param name="t13" select="$pl01/HoatDongMG/ct13_5"/>
							<xsl:with-param name="coThueGTGT" select="1"/>
						</xsl:call-template>
						<tr>
							<td class="align-c">
								<b>VII</b>
							</td>
							<td colspan="2" class="align-c">
								<b>TỔNG CỘNG</b>
							</td>
							<td class="align-r">
								<b>[14] <xsl:value-of select="ihtkk:formatNumber($pl01/ct14)"/>
								</b>
							</td>
							<td class="align-r">
								<b>[15] <xsl:value-of select="ihtkk:formatNumber($pl01/ct15)"/>
								</b>
							</td>
							<td class="align-r">
								<b>[16] <xsl:value-of select="ihtkk:formatNumber($pl01/ct16)"/>
								</b>
							</td>
							<td class="align-r">
								<b>[17] <xsl:value-of select="ihtkk:formatNumber($pl01/ct17)"/>
								</b>
							</td>
							<td class="align-r">
								<b>[18] <xsl:value-of select="ihtkk:formatNumber($pl01/ct18)"/>
								</b>
							</td>
						</tr>
					</table>
				</div>
			</div>
			<xsl:call-template name="tkhaiFooter_PL01_BK_XSBHDCMG_TT89"/>
		</xsl:if>
		<table style="page-break-inside:avoid;width:100%">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>
	<xsl:template name="nhomPhuLuc">
		<xsl:param name="so"/>
		<xsl:param name="ten"/>
		<xsl:param name="ds"/>
		<xsl:param name="hauTo"/>
		<xsl:param name="t09"/>
		<xsl:param name="t10"/>
		<xsl:param name="t11"/>
		<xsl:param name="t12"/>
		<xsl:param name="t13"/>
		<xsl:param name="coThueGTGT"/>
		<tr>
			<td class="align-c">
				<b>
					<xsl:value-of select="$so"/>
				</b>
			</td>
			<td colspan="7">
				<b>
					<xsl:value-of select="$ten"/>
				</b>
			</td>
		</tr>
		<xsl:for-each select="$ds">
			<tr>
				<td class="align-c">
					<xsl:value-of select="position()"/>
				</td>
				<td>
					<xsl:value-of select="ct07"/>
				</td>
				<td class="align-c">
					<xsl:value-of select="ct08"/>
				</td>
				<td class="align-r">
					<xsl:value-of select="ihtkk:formatNumber(ct09)"/>
				</td>
				<td class="align-r">
					<xsl:if test="$coThueGTGT=1">
						<xsl:value-of select="ihtkk:formatNumber(ct10)"/>
					</xsl:if>
				</td>
				<td class="align-r">
					<xsl:value-of select="ihtkk:formatNumber(ct11)"/>
				</td>
				<td class="align-r">
					<xsl:if test="$coThueGTGT=1">
						<xsl:value-of select="ihtkk:formatNumber(ct12)"/>
					</xsl:if>
				</td>
				<td class="align-r">
					<xsl:if test="$coThueGTGT=1">
						<xsl:value-of select="ihtkk:formatNumber(ct13)"/>
					</xsl:if>
				</td>
			</tr>
		</xsl:for-each>
		<tr>
			<td/>
			<td colspan="2" class="align-c">
				<b>Tổng cộng</b>
			</td>
			<td class="align-r">
				<b>[09.<xsl:value-of select="$hauTo"/>] <xsl:value-of select="ihtkk:formatNumber($t09)"/>
				</b>
			</td>
			<td class="align-r">
				<xsl:if test="$coThueGTGT=1">
					<b>[10.<xsl:value-of select="$hauTo"/>] <xsl:value-of select="ihtkk:formatNumber($t10)"/>
					</b>
				</xsl:if>
			</td>
			<td class="align-r">
				<b>[11.<xsl:value-of select="$hauTo"/>] <xsl:value-of select="ihtkk:formatNumber($t11)"/>
				</b>
			</td>
			<td class="align-r">
				<xsl:if test="$coThueGTGT=1">
					<b>[12.<xsl:value-of select="$hauTo"/>] <xsl:value-of select="ihtkk:formatNumber($t12)"/>
					</b>
				</xsl:if>
			</td>
			<td class="align-r">
				<xsl:if test="$coThueGTGT=1">
					<b>[13.<xsl:value-of select="$hauTo"/>] <xsl:value-of select="ihtkk:formatNumber($t13)"/>
					</b>
				</xsl:if>
			</td>
		</tr>
	</xsl:template>
</xsl:stylesheet>