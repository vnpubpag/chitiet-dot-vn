<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzẩảàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếễọộồốịỳủơổỗ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZẨẢÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔỖ'"/><xsl:template name="tbaoHeader_01_TT89">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="moTaBieuMau"/>
	<xsl:param name="loaiTokhai"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td colspan="2" align="right">
					<div/>
					<div class="bieu_mau_div" style="width: 30%; float: right;">
						<div>Mẫu số: <b>
								<xsl:value-of select="$mauTBao"/>
							</b>
							 <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau"/>
                           ) </span>
                            
						</div>
						<br/>
					</div>	
				</td>
			</tr>
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						BỘ TÀI CHÍNH <br/>
						<b>CỤC THUẾ </b><br/>
						 _______________<br/></div>
						 <div class="align-c">Số: <xsl:value-of select="$soTBao"/>/TB-TĐT
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b><br/>
					_______________<br/>
					<i>Hà Nội, ngày <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<br/><br/><br/>
					<b>THÔNG BÁO</b><br/>
				<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='Y'"><b>Về việc tiếp nhận <xsl:value-of select="$loaiTokhai"/></b>
						</xsl:if>
				<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='N'"><b>Về việc không tiếp nhận <xsl:value-of select="$loaiTokhai"/></b>
						</xsl:if>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
	
	
	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue"/>
		<xsl:variable name="ttinDaiLyThue" select="TBaoThueDTu/TBaoThue/TTinChung/DaiLyThue"/>
		<xsl:variable name="ttinCQT" select="TBaoThueDTu/TBaoThue/TTinChung/CQT"/>
		<xsl:variable name="NNhanTBaoThue" select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue"/>
		<xsl:variable name="ndungTBao" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="tenHoSo_ChungTu" select="TBaoThueDTu/TBaoThue/NDungTBao/HoSoThue/CTietHoSoThue/tenHoSo_ChungTu"/>
		<xsl:variable name="loaiTokhai" select="'Hồ sơ đăng ký thuế'"/>
		
		<xsl:variable name="tenNNhan">
		    <xsl:choose>
		        <xsl:when test="$ndungTBao/loaiNNT = 'CN'">
		            <xsl:text>Ông/Bà </xsl:text>
		            <xsl:value-of select="$NNhanTBaoThue/tenNNT"/>
		        </xsl:when>
		        <xsl:otherwise>
		            <xsl:value-of select="$NNhanTBaoThue/tenNNT"/>
		        </xsl:otherwise>
		    </xsl:choose>
		</xsl:variable>

		<xsl:call-template name="tbaoHeader_01_TT89">
			<xsl:with-param name="mauTBao" select="'01/TB-TĐT'"/>
			<xsl:with-param name="soTBao" select="$tbThue/soTBao"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/ngayTBao"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/tenTBao"/>
			<xsl:with-param name="loaiTokhai" select="$loaiTokhai"/>
		</xsl:call-template>
		<br/>
		<div>          Căn cứ quy định tại Luật Quản lý thuế ngày 10/12/2025;</div>
		<div>          Căn cứ quy định tại Thông tư số 89/2026/TT-BTC ngày 30/6/2026 của Bộ trưởng Bộ Tài chính;</div>
		<div>          Căn cứ quy định tại Thông tư số 90/2026/TT-BTC ngày 30/6/2026 của Bộ trưởng Bộ Tài chính;</div>
		<div>          Căn cứ Hồ sơ đăng ký thuế của <xsl:value-of select="$tenNNhan"/>
		gửi đến <xsl:value-of select="$ttinCQT/tenCQTQuanLy"/> đã được Hệ thống thông tin giải quyết thủ tục hành chính ghi nhận.</div>
		<div>          Cơ quan thuế thông báo kết quả xử lý hồ sơ, chứng từ điện tử như sau:</div><br/>
		
		<div><b>1. Thông tin hồ sơ, chứng từ điện tử</b></div><br/>
		
		<table class="tkhai_table">
			<tr>
				<td class="align-c"><b>Tên hồ sơ/chứng từ</b></td>
				<td class="align-c"><xsl:value-of select="$tenHoSo_ChungTu"/></td>
				<td class="align-c"><b>Mẫu số</b></td>
				<td class="align-c"><xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/mauSo"/></td>
			</tr>
			<tr>
				<td class="align-c"><b>Loại hồ sơ/chứng từ</b></td>
				<td class="align-c">
					Hồ sơ Đăng ký thuế
				</td>
				<td class="align-c"><b>Kỳ tính thuế</b></td>
				<td class="align-c"/>
			</tr>
			<tr>
				<td class="align-c"><b>Lần nộp</b></td>
				<td class="align-c"/>
				<td class="align-c"><b>Kỳ hoàn/miễn/giảm thuế</b></td>
				<td class="align-c"/>
			</tr>
			<tr>
				<td class="align-c"><b>Thời điểm ghi nhận</b></td>
				<td class="align-c">
					<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayNopThucTe,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayNopThucTe,'mi')"/> phút ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayNopThucTe,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayNopThucTe,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayNopThucTe,'yyyy')"/>
				</td>
				<td class="align-c"><b>Mã hồ sơ TTHC</b></td>
				<td class="align-c"><xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/ma_HoSo"/></td>
			</tr>
			<tr>
				<td class="align-c"><b>Mã giao dịch điện tử</b></td>
				<td class="align-c"><xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/maGiaoDichDTu"/></td>
				<td class="align-c"><b>Hồ sơ khai thuế đồng thời là hồ sơ hoàn/miễn/giảm thuế</b></td>
				<td class="align-c">
					<xsl:if test="$ndungTBao/HoSoThue/CTietHoSoThue/hoSo_Hoan_mien_giam='false'">
						<input type="checkbox"/> 
					</xsl:if>
					<xsl:if test="$ndungTBao/HoSoThue/CTietHoSoThue/hoSo_Hoan_mien_giam='true'">
						<input type="checkbox" checked="true"/>
					</xsl:if>
				</td>
			</tr>
		</table><br/>
		
		<div><b>2. Kết quả xử lý</b></div><br/>
		
		<xsl:if test="$ndungTBao/trangThai='Y'">
		
			<div>
				          Hồ sơ đăng ký thuế của <xsl:value-of select="$tenNNhan"/> đã được cơ quan thuế tiếp nhận giải quyết.</div>
			<div>          Ngày tiếp nhận giải quyết: ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayChapNhan,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayChapNhan,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayChapNhan,'yyyy')"/></div>
			<xsl:if test="$ndungTBao/hoSo_TDTTKhongCQT='true'">
				<div>          Ngày người nộp thuế hoàn thành thủ tục hành chính: ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoanThanh,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoanThanh,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoanThanh,'yyyy')"/></div>
			</xsl:if>
			<xsl:if test="$ndungTBao/hoSo_TDTTKhongCQT='false'">
				<div>          Thời gian hẹn trả kết quả giải quyết: 
					<xsl:choose>

			            <!-- (1.1) Đăng ký thuế lần đầu -->
			            <xsl:when test="$ndungTBao/HoSo_DKTCapMoi/HoSoLanDau = 'true'">
			                Cơ quan thuế sẽ gửi Giấy chứng nhận ĐKT hoặc
			                Thông báo MST trong thời hạn 03 (ba) ngày làm việc kể từ ngày cơ quan thuế nhận
			                được hồ sơ của NNT
			            </xsl:when>
			
			            <!-- (1.2) Hồ sơ ĐKT cho cá nhân qua cơ quan chi trả thu nhập -->
			            <xsl:when test="$ndungTBao/HoSo_DKTCapMoi/HoSoCaNQuaCQChiTra = 'true'">
			                Cơ quan thuế sẽ trả Thông báo danh sách mã số
			                thuế của cá nhân đăng ký thuế qua cơ quan chi trả thu nhập mẫu 14-MST hoặc
			                Thông báo về việc &lt;không cấp MST cho &lt;cá nhân/người phụ thuộc&gt; đăng
			                ký thuế qua cơ quan chi trả thu nhập&gt;/&lt;không cập nhật thông tin ĐKT
			                thay đổi cho &lt;cá nhân/người phụ thuộc&gt; đăng ký qua cơ quan chi trả thu
			                nhập&gt; mẫu 40/TB-TĐT vào thư điện tử của người nộp thuế trong thời hạn 03
			                (ba) ngày làm việc kể từ ngày cơ quan thuế nhận được hồ sơ của NNT
			            </xsl:when>
			
			            <!-- (1.3) Hồ sơ ĐKT cho người phụ thuộc -->
			            <xsl:when test="$ndungTBao/HoSo_DKTCapMoi/HoSoNguoiPT = 'true'">
			                Cơ quan thuế sẽ trả Thông báo danh sách mã số
			                thuế của người phụ thuộc đăng ký thuế qua cơ quan chi trả thu nhập mẫu 14-MST
			                hoặc Thông báo về việc &lt;không cấp MST cho &lt;cá nhân/người phụ thuộc&gt;
			                đăng ký thuế qua cơ quan chi trả thu nhập&gt;/&lt;không cập nhật thông tin
			                ĐKT thay đổi cho &lt;cá nhân/người phụ thuộc&gt; đăng ký qua cơ quan chi trả
			                thu nhập&gt; mẫu 40/TB-TĐT vào thư điện tử của người nộp thuế trong thời hạn
			                03 (ba) ngày làm việc kể từ ngày cơ quan thuế nhận được hồ sơ của NNT
			            </xsl:when>
			
			            <!-- (3) Thay đổi thông tin trên GCN ĐKT/Thông báo MST -->
			            <xsl:when test="$ndungTBao/hoSo_TDTTThayDoiGCN = 'true'">
			                Cơ quan thuế sẽ trả Giấy chứng nhận ĐKT hoặc
			                Thông báo MST trong thời hạn 03 (ba) ngày làm việc kể từ ngày cơ quan thuế nhận
			                được hồ sơ của NNT
			            </xsl:when>
			
			            <!-- (4) Chuyển đi - không liên thông -->
			            <xsl:when test="$ndungTBao/hoSo_TDTTChuyenDi = 'true'">
			                Cơ quan thuế sẽ trả Thông báo về việc hồ sơ thuộc diện phải kiểm tra tại trụ sở của NNT trong thời hạn 02 (hai) ngày làm việc kể từ ngày tiếp nhận hồ sơ ghi trên thông báo này; trả Thông báo về việc người nộp thuế chuyển địa điểm trong thời hạn 05 (năm) ngày làm việc kể từ ngày ký quyết định xử phạt vi phạm hành chính về thuế (nếu có) hoặc kết luận kiểm tra.<br/>

							          Trường hợp NNT không thuộc diện phải kiểm tra tại trụ sở của NNT, Cơ quan thuế sẽ trả Thông báo về việc người nộp thuế chuyển địa điểm trong thời hạn 07 (bảy) ngày làm việc kể từ ngày tiếp nhận hồ sơ ghi trên thông báo này.<br/>

							          Sau khi nhận được Thông báo chuyển địa điểm, người nộp thuế cần thực hiện tiếp thủ tục đăng ký với cơ quan thuế nơi chuyển đến (đối với người nộp thuế thuộc đối tượng thực hiện đăng ký thuế trực tiếp với cơ quan thuế) hoặc cơ quan đăng ký kinh doanh (đối với người nộp thuế thuộc đối tượng thực hiện đăng ký thuế theo cơ chế một cửa liên thông) để được cập nhật thông tin thay đổi theo quy định.
			            </xsl:when>
			
			            <!-- (5) Chuyển đến -->
			            <xsl:when test="$ndungTBao/hoSo_TDTTChuyenDen = 'true'">
			                Cơ quan thuế sẽ sẽ cập nhật thông tin ĐKT thay đổi cho NNT trên Hệ thống
			                thông tin quản lý thuế và trả Giấy chứng nhận ĐKT hoặc Thông báo MST trong thời
			                hạn 03 (ba) ngày làm việc kể từ ngày cơ quan thuế nhận được hồ sơ của NNT.
			            </xsl:when>
			
			            <!-- (6) Tạm ngừng kinh doanh -->
			            <xsl:when test="$ndungTBao/hoSo_KDTruocHan = 'true'">
			                Cơ quan thuế sẽ cập nhật thông tin tạm ngừng kinh doanh cho người nộp
			                thuế trên Hệ thống thông tin quản lý thuế theo quy định. Trường hợp có đơn vị
			                phụ thuộc, mã số thuế nộp thay bị tự động tạm ngừng kinh doanh theo đơn vị chủ
			                quản, cơ quan thuế sẽ trả thêm Thông báo về việc mã số thuế tạm ngừng kinh
			                doanh theo đơn vị chủ quản trong quá trình giải quyết hồ sơ.
			            </xsl:when>
			
			            <!-- (7) Tiếp tục kinh doanh trước thời hạn -->
			            <xsl:when test="$ndungTBao/hoSo_TamNgungKD = 'true'">
			                Cơ quan thuế sẽ cập nhật thông tin tiếp tục kinh doanh trước thời hạn
			                đã thông báo cho người nộp thuế trên Hệ thống thông tin quản lý thuế theo quy
			                định. Trường hợp có mã số thuế nộp thay được tự động khôi phục tạm ngừng kinh
			                doanh trước thời hạn theo đơn vị chủ quản, cơ quan thuế sẽ trả thêm Thông báo
			                về việc mã số thuế khôi phục tạm ngừng kinh doanh trước thời hạn theo đơn vị
			                chủ quản trong quá trình giải quyết hồ sơ
			            </xsl:when>
			
			            <!-- (8) Chấm dứt hiệu lực - có liên thông -->
			            <xsl:when test="$ndungTBao/hoSo_ChamDutHL = 'true'">
			                Cơ quan thuế sẽ trả Thông báo người nộp thuế ngừng hoạt động và đang làm thủ tục chấm dứt hiệu lực mã số thuế trong thời hạn 02 (hai) ngày làm việc kể từ ngày tiếp nhận hồ sơ ghi trên thông báo này và trả Thông báo về việc người nộp thuế chấm dứt hiệu lực mã số thuế (đối với người nộp thuế thuộc đối tượng thực hiện đăng ký thuế trực tiếp với cơ quan thuế) hoặc Thông báo về việc người nộp thuế hoàn thành nghĩa vụ thuế (đối với người nộp thuế thuộc đối tượng thực hiện đăng ký thuế theo cơ chế một cửa liên thông) trong thời hạn 03 ngày làm việc kể từ ngày người nộp thuế hoàn thành nghĩa vụ thuế, hóa đơn.<br/>

							          Trường hợp có đơn vị phụ thuộc, mã số thuế nộp thay bị tự động đóng theo đơn vị chủ quản, cơ quan thuế sẽ trả thêm Thông báo về việc mã số thuế bị đóng theo đơn vị chủ quản trong quá trình giải quyết hồ sơ.<br/>

							          Trường hợp người nộp thuế thuộc đối tượng thực hiện đăng ký thuế theo cơ chế một cửa liên thông, sau khi nhận được Thông báo về việc hoàn thành nghĩa vụ thuế, hóa đơn với cơ quan thuế, người nộp thuế cần nộp hồ sơ giải thể đến cơ quan đăng ký kinh doanh để hoàn tất thủ tục giải thể, chấm dứt hoạt động theo quy định.
			            </xsl:when>
			
			            <!-- (9.1) Khôi phục MST - lý do 01 hoặc 09 -->
			            <xsl:when test="$ndungTBao/hoSo_KhoiPhucMST_1a = 'true'">
			                Cơ quan thuế sẽ trả Thông báo khôi phục mã số thuế trong thời hạn 03
			                (ba) ngày làm việc kể từ ngày cơ quan thuế nhận được hồ sơ của NNT. Trường hợp
			                có đơn vị phụ thuộc, mã số thuế nộp thay được tự động khôi phục mã số thuế theo
			                đơn vị chủ quản, cơ quan thuế sẽ trả thêm Thông báo về việc mã số thuế được
			                khôi phục theo đơn vị chủ quản trong quá trình giải quyết hồ sơ
			            </xsl:when>
			
			            <!-- (9.2) Khôi phục MST - lý do 02, 03 hoặc 10 -->
			            <xsl:when test="$ndungTBao/hoSo_KhoiPhucMST_1b = 'true'">
			                Cơ quan thuế sẽ trả Thông báo khôi phục mã số thuế trong thời hạn 03
			                (ba) ngày làm việc kể từ ngày người nộp thuế chấp hành đầy đủ hành vi vi phạm
			                hành chính về thuế và hóa đơn, nộp đủ số tiền còn nợ ngân sách. Trường hợp có
			                đơn vị phụ thuộc, mã số thuế nộp thay được tự động khôi phục mã số thuế theo đơn
			                vị chủ quản, cơ quan thuế sẽ trả thêm Thông báo về việc mã số thuế được khôi
			                phục theo đơn vị chủ quản trong quá trình giải quyết hồ sơ
			            </xsl:when>
			
			            <!-- (10) Hủy chuyển địa điểm -->
			            <xsl:when test="$ndungTBao/hoSo_HuyChuyenDD = 'true'">
			                Cơ quan thuế sẽ trả Thông báo xác nhận NNT hủy chuyển địa điểm trong
			                thời hạn 03 (ba) ngày làm việc kể từ ngày cơ quan thuế nhận được hồ sơ của NNT
			            </xsl:when>
			
			        </xsl:choose>
				</div>
				<div>          Trường hợp hồ sơ cần giải trình, bổ sung thông tin, tài liệu, cơ quan thuế sẽ có thông báo gửi người nộp thuế.</div>
				<div>          Kết quả giải quyết hồ sơ được trả qua Hệ thống thông tin giải quyết thủ tục hành chính.</div>
			
			</xsl:if>
			
		</xsl:if>
		
		<xsl:if test="$ndungTBao/trangThai='N'">
			
			<div>          Cơ quan thuế không tiếp nhận <xsl:value-of select="$tenHoSo_ChungTu"/> của <xsl:value-of select="$tenNNhan"/>, cụ thể như sau:</div>
			
			<table class="tkhai_table">
				<tr>
					<td class="align-c"><b>STT</b></td>
					<td class="align-c"><b>Tên hồ sơ/chứng từ</b></td>
					<td class="align-c"><b>Mẫu số</b></td>
					<td class="align-c"><b>Thông tin có sai sót/Lý do không tiếp nhận</b></td>
					<td class="align-c"><b>Hướng dẫn xử lý</b></td>
					<td class="align-c"><b>Ghi chú</b></td>
				</tr>
				<xsl:for-each select="$ndungTBao/LyDo/CTietLyDo">
					<xsl:variable name="currentRows" select="position()"/>
					<tr>
						<td class="align-c"><xsl:value-of select="$currentRows"/></td>
						<td class="align-l"><xsl:value-of select="$tenHoSo_ChungTu"/></td>
						<td class="align-l"><xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/mauSo"/></td>
						<td class="align-l"><xsl:value-of select="tenNhomLoi"/> (<xsl:value-of select="tenLoi"/>)</td>
						<td class="align-l"><xsl:value-of select="huongDanXuLy"/></td>
						<td class="align-l"><xsl:value-of select="ghiChu"/></td>
					</tr>

				</xsl:for-each>
			</table><br/>
			<div>          Đề nghị <xsl:value-of select="$tenNNhan"/> điều chỉnh và gửi lại hồ sơ, chứng từ điện tử theo hướng dẫn nêu trên để được ghi nhận nghĩa vụ nộp 
			<xsl:value-of select="$tenHoSo_ChungTu"/> theo quy định.</div>
		</xsl:if>
		
		<br/>
		<div>          Nếu có vướng mắc, đề nghị truy cập Tài khoản giao dịch điện tử của người nộp thuế tại <xsl:value-of select="$ndungTBao/duongDan"/> hoặc liên hệ với 
		<xsl:value-of select="$ttinCQT/tenCQTQuanLy"/> để được hỗ trợ.</div>
		<div>          Cơ quan thuế thông báo để <xsl:value-of select="$tenNNhan"/> được biết và thực hiện./.</div><br/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>