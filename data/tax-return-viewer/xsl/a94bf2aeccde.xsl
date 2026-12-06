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
	</xsl:template><xsl:template name="tkhaiHeader_PL_06TNCN_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguPhuLuc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="tenPL_" select="$tenPL"/>
					<xsl:with-param name="ghiChuPL_" select="$ghiChuPL"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="$kyKKhai"/>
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
	<xsl:template name="tkhaiFooter_06TNCN_TT89">
		<xsl:variable name="k" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/>
		<span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./.</span>
		<div class="footer_div">
			<table width="100%">
				<tr>
					<td width="35%">
						<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
					</td>
					<td width="65%" class="align-c">
						<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($k/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($k/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($k/TKhaiThue/ngayKy,'yyyy')"/>
						</i>
					</td>
				</tr>
				<tr>
					<td>Họ và tên: <xsl:value-of select="$k/DLyThue/NVienDLy/tenNVienDLyThue"/>
						<br/>Chứng chỉ nghiệp vụ chuyên môn về thuế số: <xsl:value-of select="$k/DLyThue/NVienDLy/cchiHNghe"/>
					</td>
					<td class="align-c">
						<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ hoặc TỔ CHỨC KHAI THAY</b>
						<br/>
						<i>(Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Xác nhận điện tử/Ký điện tử)</i>
						<br/>
						<br/>
						<xsl:value-of select="$k/TKhaiThue/nguoiKy"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
  <xsl:template match="/">
    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
    <xsl:variable name="p" select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_06_2_BK_TNCN"/>
    <xsl:variable name="m" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
    <xsl:if test="$p">
      <xsl:call-template name="tkhaiHeader_PL_06TNCN_TT89">
        <xsl:with-param name="mauTKhai" select="'06-2/BK-TNCN'"/>
        <xsl:with-param name="moTaBieuMau" select="$m"/>
        <xsl:with-param name="tenPL" select="'BẢNG KÊ CHI TIẾT CÁ NHÂN CÓ THU NHẬP TỪ NHẬN CỔ PHIẾU THƯỞNG, CỔ PHIẾU ESOP TRONG NĂM TÍNH THUẾ'"/>
        <xsl:with-param name="ghiChuPL" select="'(Kèm theo Tờ khai mẫu số 06/TNCN kê khai vào hồ sơ khai thuế của tháng/quý cuối cùng trong năm tính thuế hoặc tháng/quý phát sinh việc chia, tách, hợp nhất, sáp nhập, giải thể, phá sản, chấm dứt hoạt động)'"/>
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
                <b>Họ và tên</b>
              </td>
              <td class="align-c">
                <b>Mã số thuế</b>
              </td>
              <td class="align-c">
                <b>Số định danh cá nhân/Hộ chiếu</b>
              </td>
              <td class="align-c">
                <b>MST tổ chức trả thu nhập</b>
              </td>
              <td class="align-c">
                <b>Tên tổ chức trả thu nhập</b>
              </td>
              <td class="align-c">
                <b>Mã chứng khoán</b>
              </td>
              <td class="align-c">
                <b>Số lượng chứng khoán</b>
              </td>
              <td class="align-c">
                <b>Mệnh giá chứng khoán</b>
              </td>
              <td class="align-c">
                <b>Số tiền chi ghi trên sổ sách kế toán</b>
              </td>
              <td class="align-c">
                <b>Tổng giá trị chuyển nhượng/giá thị trường tại thời điểm chuyển nhượng</b>
              </td>
              <td class="align-c">
                <b>Giá trị mua cổ phiếu ưu đãi</b>
              </td>
              <td class="align-c">
                <b>Thu nhập chịu thuế TNCN</b>
              </td>
              <td class="align-c">
                <b>Số thuế TNCN đã khấu trừ</b>
              </td>
            </tr>
            <tr>
              <td>[06]</td>
              <td>[07]</td>
              <td>[08]</td>
              <td>[09]</td>
              <td>[10]</td>
              <td>[11]</td>
              <td>[12]</td>
              <td>[13]</td>
              <td>[14]</td>
              <td>[15]</td>
              <td>[16]</td>
              <td>[17]</td>
              <td>[18]</td>
              <td>[19]</td>
            </tr>
            <xsl:for-each select="$p/TNCoPhieuThuong/NDungTNCoPhieuThuong">
              <tr>
                <td class="align-c">
                  <xsl:value-of select="position()"/>
                </td>
                <td>
                  <xsl:value-of select="ct07_hoTen"/>
                </td>
                <td>
                  <xsl:value-of select="ct08_mst"/>
                </td>
                <td>
                  <xsl:value-of select="ct09_cmt"/>
                </td>
                <td>
                  <xsl:value-of select="ct10"/>
                </td>
                <td>
                  <xsl:value-of select="ct11"/>
                </td>
                <td>
                  <xsl:value-of select="ct12"/>
                </td>
                <td class="align-r">
                  <xsl:value-of select="ihtkk:formatNumber(ct13)"/>
                </td>
                <td class="align-r">
                  <xsl:value-of select="ihtkk:formatNumber(ct14)"/>
                </td>
                <td class="align-r">
                  <xsl:value-of select="ihtkk:formatNumber(ct15)"/>
                </td>
                <td class="align-r">
                  <xsl:value-of select="ihtkk:formatNumber(ct16)"/>
                </td>
                <td class="align-r">
                  <xsl:value-of select="ihtkk:formatNumber(ct17)"/>
                </td>
                <td class="align-r">
                  <xsl:value-of select="ihtkk:formatNumber(ct18)"/>
                </td>
                <td class="align-r">
                  <xsl:value-of select="ihtkk:formatNumber(ct19)"/>
                </td>
              </tr>
            </xsl:for-each>
            <tr>
              <td colspan="7" class="align-c">
                <b>Tổng cộng</b>
              </td>
              <td>
                <b>[20] <xsl:value-of select="ihtkk:formatNumber($p/ct20)"/></b>
              </td>
              <td>
                <b>[21] <xsl:value-of select="ihtkk:formatNumber($p/ct21)"/></b>
              </td>
              <td>
                <b>[22] <xsl:value-of select="ihtkk:formatNumber($p/ct22)"/></b>
              </td>
              <td>
                <b>[23] <xsl:value-of select="ihtkk:formatNumber($p/ct23)"/></b>
              </td>
              <td>
                <b>[24] <xsl:value-of select="ihtkk:formatNumber($p/ct24)"/></b>
              </td>
              <td>
                <b>[25] <xsl:value-of select="ihtkk:formatNumber($p/ct25)"/></b>
              </td>
              <td>
                <b>[26] <xsl:value-of select="ihtkk:formatNumber($p/ct26)"/></b>
              </td>
            </tr>
          </table>
        </div>
      </div>
      <xsl:call-template name="tkhaiFooter_06TNCN_TT89"/>
      <div>
        <b>
          <u>Ghi chú:</u>
        </b> Trường hợp chưa có mã chứng khoán thì khai thông tin mã số thuế của tổ chức phát hành chứng khoán tại chỉ tiêu [12].</div>
    </xsl:if>
    <table style="page-break-inside:avoid;width:100%">
      <tr>
        <td>
          <div id="sigDiv"/>
        </td>
      </tr>
    </table>
  </xsl:template>
</xsl:stylesheet>