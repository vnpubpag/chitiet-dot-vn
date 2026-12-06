<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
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
    <xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
    <xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
    <xsl:variable name="ghiChuPL" select="'Kèm theo tờ khai 05/KK-TNCN hoặc Kèm theo tờ khai 06/TNCN'"/>
    <!-- Phụ lục 05-1/PBT-KK-TNCN TT89 -->
    <xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_05_1_PBT_KK_TNCN"/>
    <xsl:variable name="pl05_1" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_05_1_PBT_KK_TNCN"/>
    <xsl:call-template name="tkhaiHeader_PL_06TNCN_TT89">
      <xsl:with-param name="mauTKhai" select="'05-1/PBT-KK-TNCN'"/>
      <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
      <xsl:with-param name="tenPL" select="'BẢNG XÁC ĐỊNH SỐ THUẾ THU NHẬP CÁ NHÂN PHẢI NỘP ĐỐI VỚI THU NHẬP TỪ TIỀN LƯƠNG, TIỀN CÔNG VÀ TRÚNG THƯỞNG'"/>
      <xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai 05/KK-TNCN hoặc Kèm theo tờ khai 06/TNCN)'"/>
    </xsl:call-template>
    <div class="ndungtkhai_div">
      <div class="content">
        <tr>
          <br/>
          <td>
            <b>I. Phân bổ thuế thu nhập cá nhân đối với thu nhập từ tiền lương, tiền công:</b>
          </td>
        </tr>
        <div class="align-r">
          <i>Đơn vị tiền: Đồng Việt Nam</i>
        </div>
        <table class="tkhai_table">
          <tr>
            <td class="align-c" rowspan="2">
              <b>STT</b>
            </td>
            <td class="align-c" rowspan="2">
              <b>Trụ sở chính/đơn vị hạch toán phụ thuộc</b>
            </td>
            <td class="align-c" rowspan="2">
              <b>Mã số thuế/ Mã địa điểm kinh doanh </b>
            </td>
            <td class="align-c" colspan="2">
              <b>Địa bàn hoạt động sản suất, kinh doanh</b>
            </td>
            <td class="align-c" rowspan="2">
              <b>Cơ quan thuế quản lý địa bàn nhận phân bổ</b>
            </td>
            <td class="align-c" rowspan="2">
              <b>Thu nhập chịu thuế trả cho cá nhân</b>
            </td>
            <td class="align-c" rowspan="2">
              <b>Thu nhập chịu thuế thuộc diện khấu trừ</b>
            </td>
            <td class="align-c" rowspan="2">
              <b>Số lượng cá nhân nhận thu nhập</b>
            </td>
            <td class="align-c" rowspan="2">
              <b>Số lượng cá nhân phát sinh khấu trừ thuế</b>
            </td>
            <td class="align-c" rowspan="2">
              <b>Số thuế TNCN đã khấu trừ</b>
            </td>
          </tr>
          <tr>
            <td class="align-c">
              <b>Xã/phường/đặc khu</b>
            </td>
            <td class="align-c">
              <b>Tỉnh</b>
            </td>
          </tr>
          <tr>
            <td class="align-c">
              <b>[06]</b>
            </td>
            <td class="align-c">
              <b>[07]</b>
            </td>
            <td class="align-c">
              <b>[08]</b>
            </td>
            <td class="align-c">
              <b>[08a]</b>
            </td>
            <td class="align-c">
              <b>[08b]</b>
            </td>
            <td class="align-c">
              <b>[09]</b>
            </td>
            <td class="align-c">
              <b>[10]</b>
            </td>
            <td class="align-c">
              <b>[11]</b>
            </td>
            <td class="align-c">
              <b>[12]</b>
            </td>
            <td class="align-c">
              <b>[13]</b>
            </td>
            <td class="align-c">
              <b>[14]</b>
            </td>
          </tr>
          <xsl:for-each select="$pl05_1/PhanBoTuTienLuong/NDungPhanBoTuTienLuong">
            <xsl:variable name="currentRows" select="position()"/>
            <tr>
              <td class="align-c">
                <xsl:value-of select="$currentRows"/>
              </td>
              <td class="align-l">
                <xsl:value-of select="ct07"/>
              </td>
              <td class="align-l">
                <xsl:value-of select="ct08"/>
              </td>
              <td class="align-l">
                <xsl:value-of select="ten_xa"/>
              </td>
              <td class="align-l">
                <xsl:value-of select="ct08b_tinh_ten"/>
              </td>
              <td class="align-l">
                <xsl:value-of select="ct09_cqt_ten"/>
              </td>
              <td class="align-r">
                <xsl:value-of select="ihtkk:formatNumber(ct10)"/>
              </td>
              <td class="align-r">
                <xsl:value-of select="ihtkk:formatNumber(ct11)"/>
              </td>
              <td class="align-r">
                <xsl:value-of select="ihtkk:formatNumber(ct12)"/>
              </td>
              <td class="align-r">
                <xsl:value-of select="ihtkk:formatNumber(ct13)"/>
              </td>
              <td class="align-r">
                <xsl:value-of select="ihtkk:formatNumber(ct14)"/>
              </td>
            </tr>
          </xsl:for-each>
          <tr>
            <td class="align-c" colspan="6">
              <b>Tổng cộng</b>
            </td>
            <td class="align-r">
              <b>
                <xsl:value-of select="ihtkk:formatNumber($pl05_1/PhanBoTuTienLuong/ct15)"/>
              </b>
            </td>
            <td class="align-r">
              <b>
                <xsl:value-of select="ihtkk:formatNumber($pl05_1/PhanBoTuTienLuong/ct16)"/>
              </b>
            </td>
            <td class="align-r">
              <b>
                <xsl:value-of select="ihtkk:formatNumber($pl05_1/PhanBoTuTienLuong/ct17)"/>
              </b>
            </td>
            <td class="align-r">
              <b>
                <xsl:value-of select="ihtkk:formatNumber($pl05_1/PhanBoTuTienLuong/ct18)"/>
              </b>
            </td>
            <td class="align-r">
              <b>
                <xsl:value-of select="ihtkk:formatNumber($pl05_1/PhanBoTuTienLuong/ct19)"/>
              </b>
            </td>
          </tr>
        </table>
        <br/>
        <tr>
          <td>
            <b>II. Phân bổ thuế thu nhập cá nhân đối với thu nhập từ trúng thưởng của cá nhân trúng thưởng xổ số điện toán:</b>
          </td>
        </tr>
        <div class="align-r">
          <i>Đơn vị tiền: Đồng Việt Nam</i>
        </div>
        <table class="tkhai_table">
          <tr>
            <td class="align-c" rowspan="2">
              <b>STT</b>
            </td>
            <td class="align-c" rowspan="2">
              <b>Chỉ tiêu</b>
            </td>
            <td class="align-c" colspan="2">
              <b>Địa bàn hoạt động sản suất, kinh doanh</b>
            </td>
            <td class="align-c" rowspan="2">
              <b>Cơ quan thuế quản lý địa bàn nhận phân bổ</b>
            </td>
            <td class="align-c" rowspan="2">
              <b>Thu nhập tính thuế cho cá nhân</b>
            </td>
            <td class="align-c" rowspan="2">
              <b>Số thuế TNCN đã khấu trừ</b>
            </td>
          </tr>
          <tr>
            <td class="align-c">
              <b>Xã/phường/đặc khu</b>
            </td>
            <td class="align-c">
              <b>Tỉnh</b>
            </td>
          </tr>
          <tr>
            <td class="align-c">
              <b>[20]</b>
            </td>
            <td class="align-c">
              <b>[21]</b>
            </td>
            <td class="align-c">
              <b>[21a]</b>
            </td>
            <td class="align-c">
              <b>[21b]</b>
            </td>
            <td class="align-c">
              <b>[22]</b>
            </td>
            <td class="align-c">
              <b>[23]</b>
            </td>
            <td class="align-c">
              <b>[24]</b>
            </td>
          </tr>
          <xsl:for-each select="$pl05_1/PhanBoTuTrungThuong/NDungPhanBoTuTrungThuong">
            <xsl:variable name="currentRows" select="position()"/>
            <tr>
              <td class="align-c">
                <xsl:value-of select="$currentRows"/>
              </td>
              <td class="align-l">
                <xsl:value-of select="ct21"/>
              </td>
              <td class="align-l">
                <xsl:value-of select="ct21a_xa_ten"/>
              </td>
              <td class="align-l">
                <xsl:value-of select="ct21b_tinh_ten"/>
              </td>
              <td class="align-l">
                <xsl:value-of select="ct22_cqt_ten"/>
              </td>
              <td class="align-r">
                <xsl:value-of select="ihtkk:formatNumber(ct23)"/>
              </td>
              <td class="align-r">
                <xsl:value-of select="ihtkk:formatNumber(ct24)"/>
              </td>
            </tr>
          </xsl:for-each>
          <tr>
            <td class="align-c" colspan="5">
              <b>Tổng cộng</b>
            </td>
            <td class="align-r">
              <b>
                <xsl:value-of select="ihtkk:formatNumber($pl05_1/PhanBoTuTrungThuong/ct25)"/>
              </b>
            </td>
            <td class="align-r">
              <b>
                <xsl:value-of select="ihtkk:formatNumber($pl05_1/PhanBoTuTrungThuong/ct26)"/>
              </b>
            </td>
          </tr>
        </table>
      </div>
    </div>
    <table style="page-break-inside: avoid;width:100%">
      <tr>
        <td>
          <div class="ghichu">
            <xsl:call-template name="tkhaiFooter_06TNCN_TT89"/>
          </div>
          <div>
            <b>
              <u>
                <i>Ghi chú:</i>
              </u>
            </b>
          </div>
          <div>
            <i>        1. Chỉ tiêu [08a], [08b]: </i>Kê khai địa bàn cấp huyện, tỉnh nơi có đơn vị phụ thuộc, địa điểm kinh doanh khác tỉnh với nơi người nộp thuế đóng trụ sở chính.</div>
          <div>
            <i>        2. Cột [21]:</i>
          </div>
          <div>
            <i/>Phân bổ thuế TNCN đối với thu nhập của cá nhân trúng thưởng được thực hiện theo điểm b Khoản 2 Điều 6 Nghị định số 122/2017/NĐ-CP ngày 13/11/2017 của Chính phủ.</div>
          <div>
            <i>        - Tên đơn vị phụ thuộc khác tỉnh với nơi NNT đóng trụ sở chính: </i>Kê khai cho tỉnh nơi đơn vị phụ thuộc đóng trụ sở vào chỉ tiêu này. Trường hợp trong một tỉnh có nhiều đơn vị phụ thuộc ở nhiều huyện thì chọn 01 đơn vị phụ thuộc tại 01 địa bàn huyện phát sinh doanh thu để kê khai vào chỉ tiêu huyện tại cột [21]. </div>
          <div>
            <i>        - Tên địa điểm kinh doanh khác tỉnh với nơi NNT đóng trụ sở chính: </i>Kê khai cho tỉnh nơi có địa điểm kinh doanh nếu phát sinh doanh thu bán vé theo từng địa điểm kinh doanh. Trường hợp có nhiều địa điểm kinh doanh trên nhiều huyện thuộc một tỉnh thì chọn 01 địa điểm kinh doanh tại 01 địa bàn huyện phát sinh doanh thu để kê khai vào cột [21].</div>
          <div>
            <i>        -  Nơi không có đơn vị phụ thuộc, địa điểm kinh doanh: </i>Kê khai cho tỉnh nơi không có đơn vị phụ thuộc, địa điểm kinh doanh nhưng có phát sinh doanh thu bán vé. Trường hợp trong một tỉnh có phát sinh doanh thu bán vé ở nhiều huyện thì chọn 01 địa bàn huyện phát sinh doanh thu để kê khai vào cột [21].</div>
          <div>
            <i>        3. Chỉ tiêu [21a], [21b]: </i>Kê khai địa bàn cấp huyện, tỉnh nơi có đơn vị phụ thuộc, địa điểm kinh doanh hoặc hoạt động bán vé khác tỉnh với nơi người nộp thuế đóng trụ sở chính. Trường hợp có nhiều đơn vị phụ thuộc, địa điểm kinh doanh hoặc hoạt động bán vé trên nhiều huyện thuộc một cơ quan thuế quản lý địa bàn nhận phân bổ là Cục Thuế thì chọn 1 đơn vị đại diện hoặc một huyện để kê khai vào chỉ tiêu này. Trường hợp có đơn vị phụ thuộc, địa điểm kinh doanh hoặc hoạt động bán vé trên nhiều huyện thuộc 1 cơ quan thuế quản lý địa bàn nhận phân bổ là Chi cục Thuế khu vực thì chọn 1 đơn vị đại diện hoặc 1 huyện do Chi cục Thuế khu vực quản lý để kê khai vào chỉ tiêu này.</div>
          <div id="sigDiv"/>
        </td>
      </tr>
    </table>
  </xsl:template>
</xsl:stylesheet>