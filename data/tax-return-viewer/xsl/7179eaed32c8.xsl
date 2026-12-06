<?xml version="1.0" encoding="UTF-8"?>
<!--
  PHỤ LỤC 03: ĐIỀU CHỈNH SỐ THUẾ PHẢI NỘP VÀ SỐ THUẾ ĐƯỢC GIẢM CỦA HỘ KINH DOANH, CÁ NHÂN KINH DOANH
  THEO NGHỊ QUYẾT SỐ 43/2026/QH16 (Mẫu 03) - kèm tờ khai 01/BĐS (TT50)

  PHẦN DÙNG CHUNG (nằm trong file chung, file này chỉ gọi template):
    - ../../include/TKhaiHeader.xsl : template tkhaiHeader_pluc_03_PhaiNop_NQ43
        Quốc hiệu, tên phụ lục, [01] Kỳ tính thuế, [02] Lần đầu, [03] Bổ sung lần thứ,
        [04] Người nộp thuế, [05] Mã số thuế, [06]-[08] Đại lý thuế (nếu có)
    - ../../include/TKhaiFooter.xsl : template tkhaiFooter_pluc_03_PhaiNop_NQ43
        Cam đoan, chữ ký, ghi chú chỉ tiêu [10], [13]

  ÁNH XẠ CHỈ TIÊU - THẺ XML (HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_PhaiNop_NQ43):
    Phần A (HKD, CNKD tự kê khai)           : CTiethoKD_tuKeKhai (lặp)
    Phần B (khấu trừ, khai thay, nộp thay)  : CTiethoKD_keKhaiThay (lặp)
      [09] STT                   : position()
      [10] Hoạt động SXKD        : ten_hoatDongSXKD   (mã: ma_hoatDongSXKD)
      [11] Mã địa điểm kinh doanh: ma_diaDiemKD       (MST địa điểm: mst_diaDiemKD, không hiển thị theo mẫu)
      [12] Tên địa điểm kinh doanh: ten_diaDiemKD
      [13] Nhóm ngành nghề       : ten_nhomNNKD       (mã: ma_nhomNNKD)
      [14] Số thuế TNCN đã kê khai giảm : soThueTNCN_duocGiam
      [15] Số thuế TNCN phải nộp do không thuộc đối tượng được giảm : soThueTNCN_phaiNop
    [16] Tổng cộng [14]          : TongCong/tongsoThueTNCN_duocGiam
    [17] Tổng cộng [15]          : TongCong/tongSoThueTNCN_phaiNop
    (maTieuMuc, tenTieuMuc: dùng cho hạch toán/hỗ trợ nộp thuế, không hiển thị trên mẫu)
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_pluc_03_PhaiNop_NQ43">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
					</td>
					<td style="width:17%; vertical-align: top;" rowSpan="3">
						<div class="bieu_mau_div">
							<div><b><xsl:value-of select="$mauTKhai"/></b></div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c"><b>PHỤ LỤC</b></td>
				</tr>
				<tr>
					<td class="bketitle"><b><xsl:value-of select="$tenPL"/></b></td>
				</tr>
				<tr>
					<td class="align-c" colspan="2"><i><xsl:value-of select="$ghiChuPL"/></i></td>
				</tr>
				<!-- [01] Kỳ tính thuế -->
				<tr>
					<td class="align-l" colspan="2">
						<br/>
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<!-- [02] Lần đầu, [03] Bổ sung lần thứ -->
				<tr>
					<td class="align-l" colspan="2">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]
						</xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]
						</xsl:if>
					</td>
				</tr>
				<!-- [04] Người nộp thuế, [05] Mã số thuế -->
				<tr>
					<td class="align-l" colspan="2">
						<b>[04]</b> Người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td class="align-l" colspan="2">
						<b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<!-- [06]-[08] Đại lý thuế (nếu có) -->
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td class="align-l" colspan="2">
							<b>[06]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td class="align-l" colspan="2">
							<b>[07]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td class="align-l" colspan="2">
							<b>[08]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
							  Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td class="align-l" colspan="2"><b>[06]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có):</td>
					</tr>
					<tr>
						<td class="align-l" colspan="2"><b>[07]</b> Mã số thuế:</td>
					</tr>
					<tr>
						<td class="align-l" colspan="2"><b>[08]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số   Ngày:</td>
					</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
<xsl:template name="tkhaiFooter_pluc_03_PhaiNop_NQ43">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.
</span>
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
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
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
	<xsl:variable name="ghiChuPL" select="''"/>

		<!-- Phụ lục 03: điều chỉnh số thuế phải nộp và số thuế được giảm -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_PhaiNop_NQ43">
		<xsl:variable name="pl03" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_PhaiNop_NQ43"/>
		<xsl:call-template name="tkhaiHeader_pluc_03_PhaiNop_NQ43">
			<xsl:with-param name="mauTKhai" select="'Mẫu 03'"/>
			<xsl:with-param name="tenPL" select="'ĐIỀU CHỈNH SỐ THUẾ PHẢI NỘP VÀ SỐ THUẾ ĐƯỢC GIẢM CỦA HỘ KINH DOANH, CÁ NHÂN KINH DOANH'"/>
			<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai 01/CNKD, 01/BĐS áp dụng đối với hộ kinh doanh, cá nhân kinh doanh đã được giảm thuế TNCN theo quy định tại Nghị quyết số 43/2026/QH16 nhưng tổng doanh thu thực tế vượt 10 tỷ đồng và phải nộp bổ sung số thuế đã được giảm)'"/>
		</xsl:call-template>

		<div class="ndungtkhai_div">
			<div class="content">
				<div class="donvitien"><i>Đơn vị tiền: đồng Việt Nam</i></div>

				<table class="tkhai_table">
					<!-- Tiêu đề cột -->
					<tr>
						<td class="align-c" rowspan="2" style="width:6%;"><b>STT</b></td>
						<td class="align-c" rowspan="2" style="width:19%;"><b>Hoạt động sản xuất kinh doanh</b></td>
						<td class="align-c" colspan="2"><b>Địa điểm kinh doanh</b></td>
						<td class="align-c" rowspan="2" style="width:16%;"><b>Nhóm ngành nghề</b></td>
						<td class="align-c" rowspan="2" style="width:16%;"><b>Số thuế TNCN đã kê khai giảm</b></td>
						<td class="align-c" rowspan="2" style="width:18%;"><b>Số thuế TNCN phải nộp do không thuộc đối tượng được giảm</b></td>
					</tr>
					<tr>
						<td class="align-c" style="width:10%;"><b>Mã địa điểm kinh doanh</b></td>
						<td class="align-c" style="width:15%;"><b>Tên địa điểm kinh doanh</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>[09]</b></td>
						<td class="align-c"><b>[10]</b></td>
						<td class="align-c"><b>[11]</b></td>
						<td class="align-c"><b>[12]</b></td>
						<td class="align-c"><b>[13]</b></td>
						<td class="align-c"><b>[14]</b></td>
						<td class="align-c"><b>[15]</b></td>
					</tr>

					<!-- A. Hộ kinh doanh, cá nhân kinh doanh tự kê khai trong năm -->
					<tr>
						<td class="align-c"><b>A</b></td>
						<td colspan="6"><b>Hộ kinh doanh, cá nhân kinh doanh tự kê khai trong năm</b></td>
					</tr>
					<xsl:choose>
						<xsl:when test="$pl03/CTiethoKD_tuKeKhai">
							<xsl:for-each select="$pl03/CTiethoKD_tuKeKhai">
								<tr>
									<td class="align-c"><xsl:value-of select="position()"/></td>
									<td><xsl:value-of select="ten_hoatDongSXKD"/></td>
									<td class="align-c"><xsl:value-of select="ma_diaDiemKD"/></td>
									<td><xsl:value-of select="ten_diaDiemKD"/></td>
									<td><xsl:value-of select="ten_nhomNNKD"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThueTNCN_duocGiam)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThueTNCN_phaiNop)"/></td>
								</tr>
							</xsl:for-each>
						</xsl:when>
						<xsl:otherwise>
							<tr>
								<td class="align-c">1</td><td/><td/><td/><td/><td/><td/>
							</tr>
						</xsl:otherwise>
					</xsl:choose>

					<!-- B. Tổ chức, cá nhân khấu trừ, khai thay, nộp thay trong năm -->
					<tr>
						<td class="align-c"><b>B</b></td>
						<td colspan="6"><b>Tổ chức, cá nhân khấu trừ, khai thay, nộp thay trong năm</b></td>
					</tr>
					<xsl:choose>
						<xsl:when test="$pl03/CTiethoKD_keKhaiThay">
							<xsl:for-each select="$pl03/CTiethoKD_keKhaiThay">
								<tr>
									<td class="align-c"><xsl:value-of select="position()"/></td>
									<td><xsl:value-of select="ten_hoatDongSXKD"/></td>
									<td class="align-c"><xsl:value-of select="ma_diaDiemKD"/></td>
									<td><xsl:value-of select="ten_diaDiemKD"/></td>
									<td><xsl:value-of select="ten_nhomNNKD"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThueTNCN_duocGiam)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThueTNCN_phaiNop)"/></td>
								</tr>
							</xsl:for-each>
						</xsl:when>
						<xsl:otherwise>
							<tr>
								<td class="align-c">1</td><td/><td/><td/><td/><td/><td/>
							</tr>
						</xsl:otherwise>
					</xsl:choose>

					<!-- Tổng cộng -->
					<tr>
						<td colspan="5" class="align-c"><b>Tổng cộng</b></td>
						<td class="align-r"><b>[16]   <xsl:value-of select="ihtkk:formatNumber($pl03/TongCong/tongsoThueTNCN_duocGiam)"/></b></td>
						<td class="align-r"><b>[17]   <xsl:value-of select="ihtkk:formatNumber($pl03/TongCong/tongSoThueTNCN_phaiNop)"/></b></td>
					</tr>
				</table>
				<div><i>(TNCN: Thu nhập cá nhân)</i></div>
			</div>
		</div>

		<xsl:call-template name="tkhaiFooter_pluc_03_PhaiNop_NQ43"/>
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