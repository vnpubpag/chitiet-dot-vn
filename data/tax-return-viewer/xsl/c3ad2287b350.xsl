<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_02_CNKD_TNCN_QTT_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:80%;text-align:center"/>
					<td style="width:20% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span>
							</div>
						</div>
					</td>
				</tr>
			</table>
			<div style="width:100%;padding-top: 10pt;text-align:center">
			<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
			<br/>────────────<br/></div>
			
			<div style="width:100%;padding-top: 10pt;text-align:center"><b>TỜ KHAI QUYẾT TOÁN THUẾ THU NHẬP CÁ NHÂN</b><br/>
			<i>(Áp dụng cho hộ kinh doanh, cá nhân kinh doanh thực hiện nộp thuế thu nhập cá nhân trên thu nhập tính thuế)</i>
			</div>
			<div style="padding-top: 6pt">
				<table width="95%">
					<tr>
				    <td class="align-r">
					<b>[01]</b> Kỳ tính thuế:
					<xsl:if test="$kieuKy='Y'"> <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</xsl:if>
				    </td>	
			        </tr>	

					<tr>
						<td class="align-c">          <b>[02] </b>Lần đầu:
							<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">☒</xsl:if>
							<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">☐</xsl:if>
						</td>
						<td class="align-l"><b>[03] </b>Bổ sung lần thứ:
							<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'"><xsl:value-of select="$ttkthue/TKhaiThue/soLan"/></xsl:if>
						</td>
					</tr>	
				</table>
			</div>
			<div class="col-md-12" style="padding: 0px 0px 0px 10px !important; text-align:center"> 
                       <xsl:if test="$tkchinh/Header/giamThue='true' or $tkchinh/Header/giamThue='1'">
						
							<input type="checkbox" id="giamThue" value="" class="cbt-ct12" checked="checked" disabled="disabled"/>
								</xsl:if>
								<xsl:if test="$tkchinh/Header/giamThue='false'or $tkchinh/Header/giamThue='0' ">
													<input type="checkbox" id="giamThue" value="" class="cbt-ct12" disabled="disabled"/>
												</xsl:if>
							<label> Giảm thuế do thiên tai, dịch bệnh, hỏa hoạn, tai nạn và bệnh hiểm nghèo
							</label>  	
			</div>
			<div style="padding-top: 10pt">
				<table class="ttinnnt_table">
					<tr>
						<td>          <b>[04] Người nộp thuế: </b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/></td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[06]</b> Địa chỉ trụ sở kinh doanh:</td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[06.1]</b> Số nhà, đường phố/xóm/ấp/thôn:  <xsl:value-of select="$tkchinh/Header/ct06_1"/></td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[06.2]</b> Xã/phường/đặc khu:  <xsl:value-of select="$tkchinh/Header/ct06_2_ten"/></td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[06.3]</b> Tỉnh/TP:  <xsl:value-of select="$tkchinh/Header/ct06_3_tinh"/></td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[07] Tổ chức/cá nhân kê khai, nộp thuế thay theo ủy quyền (nếu có): </b> <xsl:value-of select="$tkchinh/Header/ct07"/></td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[07.1]</b> Mã số thuế:  <xsl:value-of select="$tkchinh/Header/ct07_1"/></td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[07.2]</b> Văn bản ủy quyền (nếu có): Số <xsl:value-of select="$tkchinh/Header/ct07_2"/> 
						ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct07_3_ngay,'dd')"/> 
						tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct07_3_ngay,'mm')"/> 
						năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct07_3_ngay,'yyyy')"/></td>
					</tr>
					<tr/>
					<xsl:if test="not($ttkthue/DLyThue)">
						<tr>
							<td>          <b>[08] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có):</b></td>
						</tr>
						<tr/>
						<tr>
							<td>          <b>[08.1]</b> Mã số thuế:</td>
						</tr>
						<tr>
							<td>          <b>[08.2]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số: ...........ngày:.......<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></td>
						</tr>
					</xsl:if>
					<xsl:if test="$ttkthue/DLyThue">
						<tr>
							<td>          <b>[08] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b> <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
							</td>
						</tr>
						<tr/>
						<tr>
							<td>          <b>[08.1]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></td>
						</tr>
						<tr>
							<td>          <b>[08.2]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số: ...........ngày:.......<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></td>
						</tr>
					</xsl:if>
				</table>
			</div>
		</div>			
	</xsl:template>
 <xsl:template name="tkhaiFooter_02_CNKD_TNCN_QTT_TT89">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<div class="footer_div">
	<table style="width:100%">
			<tr>
				<td width="35%">
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td width="65%" class="align-c">
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
			</tr>
			<tr>
				<td>
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
				<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i>(Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Xác nhận điện tử/Ký điện tử)</i>
				</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
				<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				<td/>
				<td class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
	</div>
	<tr>
	                <td><i><b><u>Ghi chú:</u></b></i></td>
					<br/>
					<i>- TMĐT: thương mại điện tử</i>
					<br/>
					<i>- ĐBHC: địa bàn hành chính</i>
					<br/>	
				</tr>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 06 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_02_CNKD_TNCN_QTT_TT89">
		<xsl:with-param name="mauTKhai" select="'02/CNKD-TNCN-QTT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng cho hộ kinh doanh, cá nhân kinh doanh thực hiện nộp thuế thu nhập cá nhân trên thu nhập tính thuế)'"/>
	 </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
			<div class="align-l"><b>A. KÊ KHAI THÔNG TIN TÍNH THUẾ</b></div>
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
						        <table class="tkhai_table">
									<tr>
										<td class="align-c"><b>STT</b></td>
										<td class="align-c"><b>Chỉ tiêu</b></td>
										<td class="align-c"><b>Mã chỉ tiêu</b></td>
										<td class="align-c"><b>Số tiền</b></td>
									</tr>
									<tr>
										<td class="align-c">1</td>
										<td>Doanh thu bán hàng hoá và cung cấp dịch vụ [09]= [09a]+[09b]+[09c]</td>
										<td class="align-c"><b>[09]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct09)"/></td>
									</tr>
									<tr>
										<td class="align-c">1.1</td>
										<td>Doanh thu từ hoạt động sản xuất kinh doanh không bao gồm các hoạt động kinh doanh trên nền tảng TMĐT, nền tảng số</td>
										<td class="align-c">[09a]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct09a)"/></td>
									</tr>
									<tr>
										<td class="align-c">1.2</td>
										<td>Doanh thu từ hoạt động kinh doanh trên nền tảng TMĐT, nền tảng số đã được khấu trừ, nộp thay</td>
										<td class="align-c">[09b]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct09b)"/></td>
									</tr>
									<tr>
										<td class="align-c">1.3</td>
										<td>Doanh thu từ hoạt động kinh doanh trên nền tảng TMĐT, nền tảng số không có chức năng thanh toán trực tiếp </td>
										<td class="align-c">[09c]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct09c)"/></td>
									</tr>
									<tr>
										<td class="align-c">2</td>
										<td>Các khoản chi được trừ [10]= [10a]+ [10b]+ [10c]+ [10d]+ [10đ]+ [10e]</td>
										<td class="align-c">[10]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct10)"/></td>
									</tr>
									<tr>
										<td class="align-c">2.1</td>
										<td>Chi phí nguyên liệu, vật liệu, nhiên liệu, năng lượng, hàng hóa sử dụng vào sản xuất, kinh doanh</td>
										<td class="align-c">[10a]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct10a)"/></td>
									</tr>
									<tr>
										<td class="align-c">2.2</td>
										<td>Chi phí tiền lương, tiền công, các khoản phụ cấp, bảo hiểm bắt buộc và các khoản chi trả cho người lao động có đóng bảo hiểm bắt buộc theo quy định; chi phí tiền lương, tiền công, các khoản phụ cấp và các khoản chi trả cho người lao động dưới 01 tháng</td>
										<td class="align-c">[10b]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct10b)"/></td>
									</tr>
									<tr>
										<td class="align-c">2.3</td>
										<td>Chi phí khấu hao tài sản cố định phục vụ cho hoạt động sản xuất, kinh doanh theo chế độ quản lý, sử dụng và trích khấu hao tài sản cố định (nếu có)</td>
										<td class="align-c">[10c]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct10c)"/></td>
									</tr>
									<tr>
										<td class="align-c">2.4</td>
										<td>Chi phí dịch vụ mua ngoài như điện, nước, điện thoại, internet, vận chuyển, thuê tài sản, sửa chữa, bảo dưỡng</td>
										<td class="align-c">[10d]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct10d)"/></td>
									</tr>
									<tr>
										<td class="align-c">2.5</td>
										<td>Chi phí trả lãi tiền vay vốn sản xuất, kinh doanh của tổ chức tín dụng theo lãi suất thực tế. Chi phí trả lãi tiền vay vốn sản xuất, kinh doanh của đối tượng không phải là tổ chức tín dụng không vượt quá mức quy định tại Bộ luật Dân sự</td>
										<td class="align-c">[10đ]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct10dd)"/></td>
									</tr>
									<tr>
										<td class="align-c">2.6</td>
										<td>Các khoản chi khác phục vụ trực tiếp hoạt động sản xuất, kinh doanh</td>
										<td class="align-c">[10e]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct10e)"/></td>
									</tr>
									<tr>
										<td class="align-c">3</td>
										<td>Thu nhập tính thuế [11]=[09]-[10]</td>
										<td class="align-c">[11]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct11)"/></td>
									</tr>
									<tr>
										<td class="align-c">4</td>
										<td>Thuế suất</td>
										<td class="align-c">[12]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct12)"/></td>
									</tr>
									<tr>
										<td class="align-c">5</td>
										<td>Số thuế TNCN phải nộp trong kỳ [13] = [11]x[12]</td>
										<td class="align-c">[13]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct13)"/></td>
									</tr>
									<tr>
										<td class="align-c">6</td>
										<td>Số thuế TNCN đã khấu trừ</td>
										<td class="align-c">[14]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct14)"/></td>
									</tr>
									<tr>
										<td class="align-c">7</td>
										<td>Số thuế TNCN đã tạm nộp trong năm</td>
										<td class="align-c">[15]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct15)"/></td>
									</tr>
									<tr>
										<td class="align-c"><i>8</i></td>
										<td>Số thuế TNCN được giảm do thiên tai, dịch bệnh, hỏa hoạn, tai nạn và bệnh hiểm nghèo theo Quyết định giảm thuế của cơ quan thuế</td>
										<td class="align-c">[16]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct16)"/></td>
									</tr>
									<tr>
										<td class="align-c">9</td>
										<td>Tổng số thuế TNCN phải nộp [17]=[13]-[14]-[15]-[16]&gt;=0</td>
										<td class="align-c">[17]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct17)"/></td>
									</tr>
									<tr>
										<td class="align-c">10</td>
										<td>Số thuế TNCN được miễn từ 50.000 đồng trở xuống [18] = [17]&gt;=50.000</td>
										<td class="align-c">[18]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct18)"/></td>
									</tr>
									<tr>
										<td class="align-c">11</td>
										<td>Số thuế TNCN còn phải nộp sau miễn số thuế từ 50.000 đồng trở xuống [19]=[17]-[18]</td>
										<td class="align-c">[19]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct19)"/></td>
									</tr>
									<tr>
										<td class="align-c">12</td>
										<td>Tổng số thuế TNCN nộp thừa [20] = [13]-[14]-[15]-[16]&gt;0</td>
										<td class="align-c">[20]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct20)"/></td>
									</tr>
									<tr>
										<td class="align-c">12.1</td>
										<td>Tổng số thuế đề nghị hoàn trả cho người nộp thuế [21] = [22]+[23]</td>
										<td class="align-c">[21]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct21)"/></td>
									</tr>
									<tr>
										<td class="align-c"><i>12.2</i></td>
										<td>Số thuế đề nghị hoàn trả cho người người nộp thuế</td>
										<td class="align-c">[22]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct22)"/></td>
									</tr>
									<tr>
										<td class="align-c"><i>12.3</i></td>
										<td>Số thuế đề nghị bù trừ cho khoản phải nộp ngân sách nhà nước khác</td>
										<td class="align-c">[23]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct23)"/></td>
									</tr>
									<tr>
										<td class="align-c"><i>12.4</i></td>
										<td>Tổng số thuế bù trừ cho các phát sinh của kỳ sau [24] = [20]-[21]</td>
										<td class="align-c">[24]</td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KeKhaiTTTinhThue/ct24)"/></td>
									</tr>
									</table>
				<br/>
				<div class="align-l"><b>B. VẬT LIỆU, DỤNG CỤ, SẢN PHẨM, HÀNG HÓA</b></div>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Nội dung</b></td>
						<td class="align-c"><b>Số dư đầu kỳ </b></td>
						<td class="align-c"><b>Nhập trong kỳ</b></td>
						<td class="align-c"><b>Xuất trong kỳ</b></td>
						<td class="align-c"><b>Tồn cuối kỳ</b></td>
					</tr>
					<tr>
							<td class="align-c"><b>[25]</b></td>
							<td class="align-c"><b>[26]</b></td>
							<td class="align-c"><b>[27]</b></td>
							<td class="align-c"><b>[28]</b></td>
							<td class="align-c"><b>[29]</b></td>
							<td class="align-c"><b>[30]</b></td>
					</tr>
					<tr>
							<td/>
							<td class="align-c"><xsl:value-of select="$tkchinh/HangHoaTonKho/noiDung"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HangHoaTonKho/soDuDauKy)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HangHoaTonKho/nhapTrongKy)"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HangHoaTonKho/xuatTrongKy)"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HangHoaTonKho/tonCuoiKy)"/></td>
					</tr>
					<tr>
						<td/>
						<td class="align-c"><b>Tổng cộng</b></td>
						<td class="align-c"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HangHoaTonKho/soDuDauKy)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HangHoaTonKho/nhapTrongKy)"/></td>
						<td class="align-c"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HangHoaTonKho/xuatTrongKy)"/></td>
						<td class="align-c"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HangHoaTonKho/tonCuoiKy)"/></td>						
					</tr>
				</table>
				<br/>
				<div class="align-l"><b>C. HỖ TRỢ THÔNG TIN NỘP THUẾ</b></div>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Nội dung các khoản nộp NSNN</b></td>
						<td class="align-c"><b>Số tiền</b></td>
						<td class="align-c"><b>Chương</b></td>
						<td class="align-c"><b>Tiểu mục</b></td>
						<td class="align-c"><b>Địa bàn hành chính </b></td>
						<td class="align-c"><b>Cơ quan thu</b></td>
						<td class="align-c"><b>Cơ quan thuế</b></td>
						<td class="align-c"><b>Hạn nộp thuế</b></td>
						
					</tr>
					<tr>
							<td class="align-c"><b>[35]</b></td>
							<td class="align-c"><b>[36]</b></td>
							<td class="align-c"><b>[37]</b></td>
							<td class="align-c"><b>[38]</b></td>
							<td class="align-c"><b>[39]</b></td>
							<td class="align-c"><b>[40]</b></td>
							<td class="align-c"><b>[41]</b></td>
							<td class="align-c"><b>[42]</b></td>
							<td class="align-c"><b>[43]</b></td>	
						</tr>
					<xsl:for-each select="$tkchinh/HoTroThongTinNopThue/ChiTietThongTinNopTHue">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							<td class="align-l"><xsl:value-of select="ten_tieumuc"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTien)"/></td>
							<td class="align-c"><xsl:value-of select="ma_chuong"/></td>
							<td class="align-c"><xsl:value-of select="ma_tieumuc"/></td>
							<td class="align-c"><xsl:value-of select="ma_DBHC"/>-<xsl:value-of select="ten_DBHC"/></td>
							<td class="align-c"><xsl:value-of select="ma_coQuanThu"/>-<xsl:value-of select="ten_coQuanThu"/></td>
							<td class="align-c"><xsl:value-of select="ma_coQuanThue"/>-<xsl:value-of select="ten_coQuanThue"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:stringDatetime(hanNopThue,'dd/mm/yyyy')"/></td>
						</tr>
					</xsl:for-each>
					<tr>
						
						<td colspan="2" class="align-c"><b>Tổng cộng</b></td>
						<td class="align-r"><b>   <xsl:value-of select="ihtkk:formatNumber($tkchinh/HoTroThongTinNopThue/tong_sotien)"/></b></td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>						
					</tr>
				</table>
				<br/>
			<div> <b>D. ĐỀ NGHỊ XỬ LÝ KHOẢN NỘP THỪA</b> </div>
				<br/>					
				<table>
						<tr>
							<td class="align-l" colspan="3"><b>[45]</b>Thông tin hoàn trả: </td>
							
						</tr>
						<!-- <tr>
							<td class="align-l" colspan="3">
							<xsl:if test="$tkchinh/DeNghiXuLyKhoanNopThua/HinhThucHoanTra/chuyenKhoan='true'">
							&#x2612; &#160;&#160;<b>[46]</b>Chuyển khoản:   
                        </xsl:if>
						<xsl:if test="$tkchinh/DeNghiXuLyKhoanNopThua/HinhThucHoanTra/chuyenKhoan='1'">
							&#x2612; &#160;&#160;<b>[46]</b>Chuyển khoản:   
                        </xsl:if>
						<xsl:if test="$tkchinh/DeNghiXuLyKhoanNopThua/HinhThucHoanTra/chuyenKhoan='false'">
							&#x2610; &#160;&#160;<b>[46]</b>Chuyển khoản:     
                        </xsl:if>
						<xsl:if test="$tkchinh/DeNghiXuLyKhoanNopThua/HinhThucHoanTra/chuyenKhoan='0'">
							&#x2610; &#160;&#160;<b>[46]</b>Chuyển khoản:     
                        </xsl:if>
							</td>					
												
						</tr> -->
						<tr>
							<td class="align-l" colspan="3"><b>[45.1]</b>Tên chủ tài khoản:     
							<xsl:value-of select="$tkchinh/DeNghiXuLyKhoanNopThua/HinhThucHoanTra/tenChuTaiKhoan"/></td>
							
						</tr>
						<tr>
							<td class="align-l"><b>[45.2]</b>Tài khoản số:     
							<xsl:value-of select="$tkchinh/DeNghiXuLyKhoanNopThua/HinhThucHoanTra/taiKhoanSo"/></td>
							<td class="align-l" colspan="2"><b>[45.3]</b>Tại Ngân hàng/KBNN:     
							<xsl:value-of select="$tkchinh/DeNghiXuLyKhoanNopThua/HinhThucHoanTra/tenNganHang"/></td>	
						</tr>				
				</table>
					<br/>	
					<div>Thông tin người nộp thuế đề nghị bù trừ khoản nộp thừa với khoản nợ, khoản thu phát sinh hoặc đề nghị hoàn kiêm bù trừ thu ngân sách nhà nước:</div>
					<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
				<table class="tkhai_table">
					<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>							
					        <td class="align-c" colspan="10"><b>Thông tin khoản nợ/khoản thu phát sinh</b></td>
							<td class="align-c" rowspan="2"><b>Số tiền còn phải nộp đề nghị bù trừ với số tiền nộp thừa</b></td>
							<td class="align-c" rowspan="2"><b>Số tiền còn phải nộp sau bù trừ</b></td>
				            
				            </tr>
							<tr>
							<td class="align-c"><b>Mã số thuế</b></td>
							<td class="align-c"><b>Tên NNT</b></td>
							<td class="align-c"><b>Mã định danh khoản phải nộp (ID)(nếu có)</b></td>
							<td class="align-c"><b>Nội dung khoản nợ/ phát sinh</b></td>
							<td class="align-c"><b>Chương</b></td>
							<td class="align-c"><b>Tiểu mục</b></td>
							<td class="align-c"><b>Tên cơ quan thuế quản lý khoản thu</b></td>
							<td class="align-c"><b>Địa bàn hành chính</b></td>
							<td class="align-c"><b>Hạn nộp</b></td>
							<td class="align-c"><b>Số tiền còn phải nộp</b></td>							
							</tr>						
							
			           
					<tr>
							<td class="align-c"><b>[46]</b></td>
							<td class="align-c"><b>[47]</b></td>
							<td class="align-c"><b>[48]</b></td>
							<td class="align-c"><b>[49]</b></td>
							<td class="align-c"><b>[50]</b></td>
							<td class="align-c"><b>[51]</b></td>
							<td class="align-c"><b>[52]</b></td>
							<td class="align-c"><b>[53]</b></td>
							<td class="align-c"><b>[54]</b></td>
							<td class="align-c"><b>[55]</b></td>
							<td class="align-c"><b>[56]</b></td>
							<td class="align-c"><b>[57]</b></td>
							<td class="align-c"><b>[58]=[56]-[57]</b></td>
						</tr>
					
						<xsl:for-each select="$tkchinh/DeNghiXuLyKhoanNopThua/DeNghiBuTru/CTietBuTru">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-c"><xsl:value-of select="ct47"/></td>
								<td class="align-c"><xsl:value-of select="ct48"/></td>
								<td class="align-c"><xsl:value-of select="ct49"/></td>
								<td class="align-c"><xsl:value-of select="ct50"/></td>
								<td class="align-c"><xsl:value-of select="ct51_maChuong"/></td>
								<td class="align-c"><xsl:value-of select="ct52_maTieuMuc"/></td>
								<td class="align-c"><xsl:value-of select="ct53_maCoQuanThu"/> - <xsl:value-of select="ct53_tenCoQuanThu"/></td>
								<td class="align-c"><xsl:value-of select="ct54_maDBHC_xa"/> - <xsl:value-of select="ct54_tenDBHC_xa"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct55_hanNop,'dd/mm/yyyy')"/> </td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct56)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct57)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct58)"/></td>	
	         				</tr>	
	         		</xsl:for-each>	
				</table>
				
		<xsl:call-template name="tkhaiFooter_02_CNKD_TNCN_QTT_TT89"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</div>	
		</div>
		<table style="page-break-inside: avoid;width:100%"/>	
					</xsl:template>	

</xsl:stylesheet>